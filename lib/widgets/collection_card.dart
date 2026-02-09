import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/collection.dart';
import '../constants/app_constants.dart';

/// Individual collection card widget with accordion functionality
/// Displays collection title, product images, and handles expand/collapse
class CollectionCard extends StatelessWidget {
  final Collection collection;
  final VoidCallback onTap;

  const CollectionCard({
    Key? key,
    required this.collection,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppConstants.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
      ),
      color: collection.isExpanded
          ? AppConstants.expandedCardColor
          : AppConstants.cardBackgroundColor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        child: Column(
          children: [
            // Collection header with title and arrow icon
            Padding(
              padding: const EdgeInsets.all(AppConstants.cardPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    collection.title,
                    style: AppConstants.collectionTitleStyle,
                  ),
                  AnimatedRotation(
                    turns: collection.isExpanded ? 0.5 : 0,
                    duration: AppConstants.expansionDuration,
                    child: const Icon(Icons.keyboard_arrow_down),
                  ),
                ],
              ),
            ),

            // Horizontal product preview (collapsed state)
            if (!collection.isExpanded && collection.products.isNotEmpty)
              _buildCollapsedPreview(),

            // Expandable content with animation
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: _buildExpandedContent(),
              crossFadeState: collection.isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: AppConstants.expansionDuration,
              sizeCurve: AppConstants.expansionCurve,
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the collapsed preview with horizontal product row
  Widget _buildCollapsedPreview() {
    final displayCount = collection.products.length > AppConstants.maxVisibleProducts
        ? AppConstants.maxVisibleProducts
        : collection.products.length;
    final remainingCount = collection.products.length - displayCount;

    return Padding(
      padding: const EdgeInsets.only(
        left: AppConstants.cardPadding,
        right: AppConstants.cardPadding,
        bottom: AppConstants.cardPadding,
      ),
      child: SizedBox(
        height: AppConstants.productImageSize,
        child: Row(
          children: List.generate(displayCount, (index) {
            final product = collection.products[index];
            final isLastVisible = index == displayCount - 1;
            final showOverlay = isLastVisible && remainingCount > 0;

            return Padding(
              padding: EdgeInsets.only(
                right: index < displayCount - 1 ? AppConstants.productImageSpacing : 0,
              ),
              child: _buildProductImage(
                product.imageUrl,
                showOverlay: showOverlay,
                overlayText: '+$remainingCount',
              ),
            );
          }),
        ),
      ),
    );
  }

  /// Builds the expanded content showing products in a grid
  Widget _buildExpandedContent() {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppConstants.cardPadding,
        right: AppConstants.cardPadding,
        bottom: AppConstants.cardPadding,
      ),
      child: Column(
        children: [
          // Product grid - shows all products without overlay
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: AppConstants.productImageSpacing,
              mainAxisSpacing: AppConstants.productImageSpacing,
              childAspectRatio: 0.75,
            ),
            itemCount: collection.products.length,
            itemBuilder: (context, index) {
              final product = collection.products[index];
              return _buildProductImage(product.imageUrl);
            },
          ),
        ],
      ),
    );
  }

  /// Builds individual product image with optional overlay
  Widget _buildProductImage(
    String imageUrl, {
    bool showOverlay = false,
    String overlayText = '',
  }) {
    final Widget imageWidget;
    if (imageUrl.startsWith('assets/')) {
      if (imageUrl.toLowerCase().endsWith('.svg')) {
        imageWidget = SvgPicture.asset(
          imageUrl,
          fit: BoxFit.cover,
        );
      } else {
        imageWidget = Image.asset(
          imageUrl,
          fit: BoxFit.cover,
        );
      }
    } else {
      imageWidget = Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.grey[300],
            child: const Icon(Icons.image, color: Colors.grey),
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: Colors.grey[300],
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
      );
    }
    return SizedBox(
      width: AppConstants.productImageSize,
      height: AppConstants.productImageSize,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            imageWidget,
            if (showOverlay)
              Container(
                color: AppConstants.overlayBackgroundColor,
                child: Center(
                  child: Text(
                    overlayText,
                    style: AppConstants.overlayTextStyle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
