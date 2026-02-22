import 'package:hive_ce/hive.dart';

import 'package:simple_finance_tracker/common/data/models/transaction_model.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<TransactionModel>(),
])
class HiveAdapters {}
