import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sales_app/providers/filter_provider.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final List<String> dateOptions = [
    "Today",
    "This Week",
    "This Month",
    "Custom"
  ];
  final List<String> statuses = ["Pending", "Invoiced", "Cancelled"];
  final List<String> customers = ["Savad Farooque", "Anees", "Rahul"];

  String? selectedDateOption;
  DateTime? startDate;
  DateTime? endDate;

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
      // ignore: use_build_context_synchronously
      context.read<FilterProvider>().setDateRange(startDate, endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<FilterProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Filters",
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.read<FilterProvider>().reset();
              Navigator.pop(context);
            },
            child: const Row(
              children: [
                Icon(Icons.visibility, color: Colors.blue),
                SizedBox(width: 15),
                Text("Filter", style: TextStyle(color: Colors.blue)),
              ],
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: Colors.grey,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: SizedBox(
                width: 150,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    minimumSize: const Size(0, 36),
                  ),
                  onPressed: () async {
                    final val = await showDialog<String>(
                      context: context,
                      builder: (ctx) {
                        return SimpleDialog(
                          title: const Text("Select Quick Date"),
                          children: dateOptions.map((d) {
                            return SimpleDialogOption(
                              onPressed: () => Navigator.pop(ctx, d),
                              child: Text(d),
                            );
                          }).toList(),
                        );
                      },
                    );

                    if (val != null) {
                      setState(() {
                        selectedDateOption = val;
                      });
                      filter.setQuickDate(val);
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedDateOption ?? "Quick Date",
                        style: const TextStyle(color: Colors.black87),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_month),
                    label: Text(
                      startDate != null
                          ? "${startDate!.day}/${startDate!.month}/${startDate!.year}"
                          : "Start Date",
                    ),
                    onPressed: () => _pickDate(context, true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_month),
                    label: Text(
                      endDate != null
                          ? "${endDate!.day}/${endDate!.month}/${endDate!.year}"
                          : "End Date",
                    ),
                    onPressed: () => _pickDate(context, false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Divider(
              thickness: 1,
              color: Colors.grey,
              height: 1,
              indent: 0,
              endIndent: 0,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: statuses.map((status) {
                final isSelected = filter.status == status;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: OutlinedButton(
                      onPressed: () => filter.setStatus(status),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isSelected ? Colors.blue : null,
                        side: BorderSide(
                            color: isSelected ? Colors.blue : Colors.grey),
                        foregroundColor:
                            isSelected ? Colors.white : Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(status, textAlign: TextAlign.center),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Customer",
                border: OutlineInputBorder(),
              ),
              value: filter.customer,
              icon: const Icon(Icons.keyboard_arrow_down),
              items: customers
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) {
                if (val != null) filter.setCustomer(val);
              },
            ),
            const SizedBox(height: 16),
            const Divider(
              thickness: 1,
              color: Colors.grey,
              height: 1,
              indent: 0,
              endIndent: 0,
            ),
            const SizedBox(height: 16),
            if (filter.customer != null)
              Wrap(
                children: [
                  Chip(
                    label: Text(filter.customer!),
                    deleteIcon: const Icon(
                      Icons.close,
                      color: Colors.blue,
                    ),
                    onDeleted: () => filter.setCustomer(null),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ],
              ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
