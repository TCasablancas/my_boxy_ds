import 'package:flutter/material.dart';
import 'package:my_boxy_ds/components/cards/mb_cart_card.dart';
import 'package:my_boxy_ds/components/containers/mb_main_view.dart';
import 'package:my_boxy_ds/ui/design_tokens/design_tokens.dart';

class CartCardView extends StatefulWidget {
  const CartCardView({super.key});

  @override
  State<CartCardView> createState() => _CartCardViewState();
}

class _CartCardViewState extends State<CartCardView> {
  final _counts = [2, 1, 1, 3];
  final _selected = <int>{0};

  @override
  Widget build(BuildContext context) {
    return MBMainView(
      viewTitle: 'Card - Carrinho',
      hasBottomMenu: false,
      child: GridView.builder(
        padding: const EdgeInsets.all(AppSizes.medium),
        itemCount: _counts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: AppSizes.small,
          crossAxisSpacing: AppSizes.small,
          mainAxisExtent: 360,
        ),
        itemBuilder: (context, index) => MBCartCard(
          imageUrl: index.isEven
              ? 'https://http2.mlstatic.com/D_NQ_NP_2X_698975-MLB113963761427_062026-F-vela-aromatica-perfumada-200g-flor-de-cerejeira-liriah.webp'
              : '',
          title: 'Vela Aromática Decorativa Perfumada 200g',
          subtitle: 'Bitna Velas',
          description: '${_counts[index]} × R\$ 12,99',
          badge: index == 1 ? 'Sem estoque' : null,
          price: 12.99 * _counts[index],
          count: _counts[index],
          onCountChanged: (value) => setState(() => _counts[index] = value),
          onRemove: () {},
          isSelected: _selected.contains(index),
          onTap: () => setState(() => _selected.contains(index) ? _selected.remove(index) : _selected.add(index)),
          onTapOptions: () {},
        ),
      ),
    );
  }
}
