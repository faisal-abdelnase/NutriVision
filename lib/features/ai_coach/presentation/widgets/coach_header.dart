import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/responsive/responsive_value.dart';
import '../../../../core/theme/theme_dimensions.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../cubit/ai_coach_cubit.dart';
import '../cubit/ai_coach_state.dart';
import 'coach_pill.dart';

class CoachHeader extends StatelessWidget {
  const CoachHeader({super.key, required this.onNewSession, this.onInsights});

  final VoidCallback onNewSession;

  final VoidCallback? onInsights;

  @override
  Widget build(BuildContext context) {
    final ai = context.aiColors;
    final surfaces = context.surfaceColors;
    final text = context.textTheme;
    final isBusy = context.select(
      (AiCoachCubit cubit) => cubit.state.isSending,
    );
    final canPop = Navigator.of(context).canPop();

    Future<void> showConversations() async {
      final cubit = context.read<AiCoachCubit>();
      final userId = cubit.state.currentConversation?.userId ??
          (cubit.state.conversations.isEmpty
              ? null
              : cubit.state.conversations.first.userId);
      if (userId == null) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => BlocProvider.value(
          value: cubit,
          child: AlertDialog(
            title: Text(context.tr('coachPreviousConversations')),
            content: SizedBox(
              width: 420,
              height: 420,
              child: BlocBuilder<AiCoachCubit, AiCoachState>(
                builder: (context, state) {
                  if (state.isLoadingConversations &&
                      state.conversations.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state.conversations.isEmpty) {
                    return Text(context.tr('coachNoPreviousConversations'));
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: state.conversations.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final conversation = state.conversations[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          conversation.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: conversation.lastMessagePreview == null
                            ? null
                            : Text(
                                conversation.lastMessagePreview!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                        selected:
                            state.currentConversation?.id == conversation.id,
                        onTap: () {
                          Navigator.of(dialogContext).pop();
                          cubit.openConversation(
                            userId: userId,
                            conversation: conversation,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(context.tr('close')),
              ),
            ],
          ),
        ),
      );
    }

    final titleStyle = responsiveValue<TextStyle>(
      context,
      xs: text.headlineSmall!,
      md: text.headlineMedium!,
      lg: text.headlineLarge!,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (canPop) ...[
              IconButton(
                tooltip: context.tr('back'),
                icon: const BackButtonIcon(),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(width: ThemeDimensions.spaceXs),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: ThemeDimensions.space12,
                    runSpacing: ThemeDimensions.spaceXs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(context.tr('coachTitle'), style: titleStyle),
                      CoachPill(
                        compact: true,
                        label: context.tr('coachBadge'),
                        background: ai.soft,
                        foreground: ai.onSoft,
                        borderColor: ai.border,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: ThemeDimensions.spaceSm),
            if (onInsights != null)
              IconButton(
                tooltip: context.tr('coachInsights'),
                icon: const Icon(Icons.insights_outlined),
                onPressed: onInsights,
              ),
            IconButton(
              tooltip: context.tr('coachPreviousConversations'),
              icon: const Icon(Icons.forum_outlined),
              onPressed: showConversations,
            ),
            TextButton.icon(
              onPressed: isBusy ? null : onNewSession,
              icon: const Icon(Icons.history, size: 18),
              label: Text(context.tr('coachNewSession')),
            ),
          ],
        ),

        const SizedBox(height: ThemeDimensions.spaceXs),

        SizedBox(
          width: double.infinity,
          child: Text(
            context.tr('coachSubtitle'),
            style: text.bodyMedium?.copyWith(color: surfaces.textSecondary),
            softWrap: true,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
