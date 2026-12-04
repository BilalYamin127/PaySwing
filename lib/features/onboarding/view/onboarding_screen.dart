import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/feedback.dart';
import '../viewmodel/onboarding_view_model.dart';
import 'onboarding_pages.dart';

/// Three skippable pages. Finishing or skipping saves settings, and the
/// router then moves to Home on its own.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _pages = PageController();

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final vm = ref.read(onboardingViewModelProvider.notifier);
    final ok = await vm.finish();
    if (!ok && mounted) {
      final error = ref.read(onboardingViewModelProvider).error;
      if (error != null) showMessage(context, error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingViewModelProvider);
    final vm = ref.read(onboardingViewModelProvider.notifier);
    ref.listen(onboardingViewModelProvider.select((s) => s.page), (_, page) {
      if (_pages.hasClients && _pages.page?.round() != page) {
        _pages.animateToPage(
          page,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: state.isSaving ? null : vm.skip,
            child: const Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pages,
                onPageChanged: vm.goTo,
                children: const [
                  WelcomePage(),
                  MoneyNowPage(),
                  NextIncomePage(),
                ],
              ),
            ),
            _PageDots(count: OnboardingState.pageCount, index: state.page),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              child: Row(
                children: [
                  if (state.page > 0)
                    TextButton(onPressed: vm.back, child: const Text('Back')),
                  const Spacer(),
                  FilledButton(
                    onPressed: state.isSaving
                        ? null
                        : state.isLastPage
                        ? _finish
                        : vm.next,
                    child: Text(state.isLastPage ? 'Start' : 'Next'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: 'Page ${index + 1} of $count',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: i == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: i == index ? scheme.primary : scheme.outlineVariant,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
