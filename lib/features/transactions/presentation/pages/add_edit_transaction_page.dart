import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'package:simple_finance_tracker/common/domain/entities/transaction_entity.dart';
import 'package:simple_finance_tracker/core/utils/enums.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_cubit.dart';
import 'package:simple_finance_tracker/features/transactions/presentation/cubits/transaction_form_cubit/transaction_form_state.dart';

class AddEditTransactionPage extends StatefulWidget {
  final TransactionEntity? transaction;

  const AddEditTransactionPage({super.key, this.transaction});

  bool get isEditing => transaction != null;

  @override
  State<AddEditTransactionPage> createState() => _AddEditTransactionPageState();
}

class _AddEditTransactionPageState extends State<AddEditTransactionPage> {
  final _formKey = GlobalKey<FormBuilderState>();

  late TransactionType _selectedType;

  String get _title =>
      widget.isEditing ? 'Edit Transaction' : 'Add Transaction';

  @override
  void initState() {
    super.initState();
    _selectedType = widget.transaction?.type ?? TransactionType.expense;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionFormCubit, TransactionFormState>(
      listener: _onStateChanged,
      child: Scaffold(
        appBar: AppBar(title: Text(_title)),
        body: FormBuilder(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FormBuilderDropdown<TransactionType>(
                name: 'type',
                initialValue: _selectedType,
                decoration: const InputDecoration(labelText: 'Type'),
                items: TransactionType.values
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.label),
                        ))
                    .toList(),
                onChanged: _onTypeChanged,
                validator: FormBuilderValidators.required(),
              ),
              const SizedBox(height: 16),
              FormBuilderDropdown<TransactionCategory>(
                name: 'category',
                initialValue: widget.transaction?.category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: TransactionCategory.forType(_selectedType)
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.label),
                        ))
                    .toList(),
                validator: FormBuilderValidators.required(),
              ),
              const SizedBox(height: 16),
              FormBuilderTextField(
                name: 'amount',
                initialValue: widget.transaction?.amount.toString(),
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  prefixText: '\$ ',
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(),
                  FormBuilderValidators.numeric(),
                  FormBuilderValidators.min(0.01,
                      errorText: 'Amount must be greater than 0'),
                ]),
              ),
              const SizedBox(height: 16),
              FormBuilderDateTimePicker(
                name: 'date',
                initialValue: widget.transaction?.date ?? DateTime.now(),
                inputType: InputType.date,
                decoration: const InputDecoration(labelText: 'Date'),
                validator: FormBuilderValidators.required(),
              ),
              const SizedBox(height: 16),
              FormBuilderTextField(
                name: 'notes',
                initialValue: widget.transaction?.notes,
                decoration: const InputDecoration(labelText: 'Notes'),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              _SubmitButton(
                isEditing: widget.isEditing,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onStateChanged(BuildContext context, TransactionFormState state) {
    if (state.status == TransactionFormStatus.success) {
      context.pop();
      return;
    }
    if (state.status == TransactionFormStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.errorMessage ?? 'An error occurred')),
      );
    }
  }

  void _onTypeChanged(TransactionType? value) {
    if (value == null) return;
    setState(() => _selectedType = value);
    _formKey.currentState?.fields['category']?.reset();
  }

  void _submit() {
    if (!(_formKey.currentState?.saveAndValidate() ?? false)) return;

    final values = _formKey.currentState!.value;
    final notes = (values['notes'] as String?)?.trim();

    final entity = TransactionEntity(
      id: widget.transaction?.id ?? const Uuid().v4(),
      amount: double.parse(values['amount'] as String),
      type: values['type'] as TransactionType,
      category: values['category'] as TransactionCategory,
      date: values['date'] as DateTime,
      notes: notes?.isEmpty ?? true ? null : notes,
    );

    final cubit = context.read<TransactionFormCubit>();
    if (widget.isEditing) {
      cubit.updateTransaction(entity);
    } else {
      cubit.addTransaction(entity);
    }
  }
}

class _SubmitButton extends StatelessWidget {
  final bool isEditing;
  final VoidCallback onPressed;

  const _SubmitButton({required this.isEditing, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isSubmitting = context.select(
      (TransactionFormCubit c) =>
          c.state.status == TransactionFormStatus.submitting,
    );
    final label = isEditing ? 'Update' : 'Add';

    return FilledButton(
      onPressed: isSubmitting ? null : onPressed,
      child: isSubmitting
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(label),
    );
  }
}
