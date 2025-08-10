import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/prompt.dart';
import 'package:intl/intl.dart';

class PromptCard extends StatelessWidget {
  final Prompt prompt;
  final VoidCallback onTap;
  final VoidCallback onCopy;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDelete;

  const PromptCard({
    super.key,
    required this.prompt,
    required this.onTap,
    required this.onCopy,
    required this.onToggleFavorite,
    required this.onDelete,
  });

  String _formatDate(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'pt') {
      return DateFormat("d 'de' MMM 'de' yyyy", 'pt_BR').format(date);
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF2D2D2D),
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      prompt.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (prompt.isFavorite)
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                prompt.content,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6200EA).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      prompt.category,
                      style: const TextStyle(
                        color: Color(0xFF6200EA),
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (prompt.tags.isNotEmpty) ...[
                    for (var tag in prompt.tags.take(3))
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          '#$tag',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                  const Spacer(),
                  Text(
                    _formatDate(context, prompt.updatedAt),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18),
                    color: Colors.grey,
                    onPressed: onCopy,
                    tooltip: AppLocalizations.of(context)!.copyToClipboard,
                  ),
                  IconButton(
                    icon: Icon(
                      prompt.isFavorite ? Icons.star : Icons.star_border,
                      size: 18,
                    ),
                    color: prompt.isFavorite ? Colors.amber : Colors.grey,
                    onPressed: onToggleFavorite,
                    tooltip: AppLocalizations.of(context)!.toggleFavorite,
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    color: Colors.grey,
                    onPressed: onTap,
                    tooltip: AppLocalizations.of(context)!.edit,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, size: 18),
                    color: Colors.grey,
                    onPressed: onDelete,
                    tooltip: AppLocalizations.of(context)!.delete,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}