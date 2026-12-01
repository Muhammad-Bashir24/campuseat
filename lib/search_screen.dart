import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';

/// Data model for a search-result restaurant card
class SearchResultItem {
  final String id;
  final String name;
  final String campusZone;
  final double rating;
  final String reviewsCount;
  final String cuisine;
  final String deliveryFee;
  final String deliveryTime;
  final String matchesText;
  final String? promoBadgeText;
  final Color? promoBadgeBg;
  final Color? promoBadgeTextColor;
  final String? featureBadgeText;
  final IconData? featureBadgeIcon;
  bool isFavorite;

  SearchResultItem({
    required this.id,
    required this.name,
    required this.campusZone,
    required this.rating,
    required this.reviewsCount,
    required this.cuisine,
    required this.deliveryFee,
    required this.deliveryTime,
    required this.matchesText,
    this.promoBadgeText,
    this.promoBadgeBg,
    this.promoBadgeTextColor,
    this.featureBadgeText,
    this.featureBadgeIcon,
    this.isFavorite = false,
  });
}

/// Data model for a filter chip
class SearchFilter {
  final String label;
  final IconData? icon;
  bool isSelected;

  SearchFilter({
    required this.label,
    this.icon,
    this.isSelected = false,
  });
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedAreaTab = 0;
  bool _isQuickDiscoveryExpanded = true;
  bool _hasSearched = false;

  final List<SearchFilter> _filters = [
    SearchFilter(
      label: 'Top Rated (4.5+)',
      icon: Icons.star_rounded,
      isSelected: true,
    ),
    SearchFilter(label: 'Under 30 mins', icon: Icons.access_time_rounded),
    SearchFilter(label: 'Free Delivery', icon: Icons.two_wheeler_rounded),
    SearchFilter(label: 'Offers', icon: Icons.local_offer_rounded),
  ];

  final List<String> _areaTabs = [
    'Everywhere',
    'Search by area location',
    'University Dining Hall',
  ];

  final List<String> _recentSearches = [
    'Jollof rice',
    'Shawarma',
    'Ice cream',
    'Bobatea',
  ];

  final List<String> _trendingSearches = [
    'Late Night Suya',
    'Breakfast Combos',
    'Student Pack',
  ];

  late List<SearchResultItem> _searchResults;

  @override
  void initState() {
    super.initState();
    _searchController.text = 'Chicken';
    _hasSearched = true;

    _searchResults = [
      SearchResultItem(
        id: '1',
        name: 'Chicken Republic',
        campusZone: 'North Campus',
        rating: 4.7,
        reviewsCount: '1.2k',
        cuisine: 'Fast Food',
        deliveryFee: '₦500 delivery',
        deliveryTime: '25–35 min',
        matchesText: 'Crunchy Fried Chicken, Spiced Rice',
      ),
      SearchResultItem(
        id: '2',
        name: 'Crispy Chooks & Fries',
        campusZone: 'Student Center',
        rating: 4.6,
        reviewsCount: '620',
        cuisine: 'Burgers & Wings',
        deliveryFee: '₦400 delivery',
        deliveryTime: '15–25 min',
        matchesText: '6pc Chicken Tenders Combo, Garlic Mayo Dip',
        promoBadgeText: '20% OFF TENDERS',
        promoBadgeBg: AppColors.primary,
        promoBadgeTextColor: Colors.white,
      ),
      SearchResultItem(
        id: '3',
        name: 'Suya & Pepper Chicken...',
        campusZone: 'Hostel Gate',
        rating: 4.9,
        reviewsCount: '940',
        cuisine: 'Barbecue & Grills',
        deliveryFee: '₦450 delivery',
        deliveryTime: '20–30 min',
        matchesText: 'Spicy Peppered Chicken Drumsticks, ...',
        featureBadgeText: 'Night Owl Pick',
        featureBadgeIcon: Icons.nightlight_round,
      ),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String query) {
    if (query.trim().isNotEmpty) {
      setState(() {
        _hasSearched = true;
      });
    }
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
      _hasSearched = false;
    });
  }

  void _toggleFilter(int index) {
    setState(() {
      _filters[index].isSelected = !_filters[index].isSelected;
    });
  }

  void _toggleFavorite(int index) {
    setState(() {
      _searchResults[index].isFavorite = !_searchResults[index].isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          // Search input + filter button
          _buildSearchInputRow(),
          const SizedBox(height: 10),
          // Filter chips row
          _buildFilterChipsRow(),
          const SizedBox(height: 12),
          // Results header
          if (_hasSearched) _buildResultsHeader(),
          if (_hasSearched) const SizedBox(height: 8),
          // Area tabs
          if (_hasSearched) _buildAreaTabs(),
          if (_hasSearched) const SizedBox(height: 4),
          // Scrollable results list
          Expanded(
            child: _hasSearched
                ? _buildResultsList()
                : _buildEmptyState(),
          ),
        ],
      ),
      bottomSheet: _buildQuickDiscoveryPanel(),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 1. App Bar
  // ─────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surfaceCanvas,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          // Brand Icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'CampusEats',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.neutralPrimary,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                'Quick Search',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.neutralSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        // Shopping bag icon
        IconButton(
          onPressed: () {},
          icon: Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(
                Icons.shopping_bag_outlined,
                color: AppColors.neutralPrimary,
                size: 24,
              ),
              Positioned(
                top: -1,
                right: -1,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        // Profile avatar
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainer,
              border: Border.all(color: AppColors.borderDivider, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/images/avatar.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.person_rounded,
                size: 22,
                color: AppColors.neutralSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 2. Search Input Row
  // ─────────────────────────────────────────────────────────────
  Widget _buildSearchInputRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.surfaceLayer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _searchController.text.isNotEmpty
                      ? AppColors.primary.withValues(alpha: 0.5)
                      : AppColors.border,
                  width: _searchController.text.isNotEmpty ? 1.5 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neutralPrimary.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  const Icon(
                    Icons.search_rounded,
                    color: AppColors.neutralSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onSubmitted: _onSearchSubmitted,
                      onChanged: (value) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search restaurants, food...',
                        hintStyle: GoogleFonts.plusJakartaSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.neutralSecondary,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutralPrimary,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: _clearSearch,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: AppColors.neutralSecondary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Filter button
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceLayer,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
              boxShadow: [
                BoxShadow(
                  color: AppColors.neutralPrimary.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.tune_rounded,
                color: AppColors.neutralPrimary,
                size: 20,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 3. Filter Chips Row (horizontal scrolling)
  // ─────────────────────────────────────────────────────────────
  Widget _buildFilterChipsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(_filters.length, (index) {
          final filter = _filters[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _buildFilterChip(
              filter: filter,
              onTap: () => _toggleFilter(index),
            ),
          );
        }),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 4. Single Filter Chip
  // ─────────────────────────────────────────────────────────────
  Widget _buildFilterChip({
    required SearchFilter filter,
    required VoidCallback onTap,
  }) {
    final isActive = filter.isSelected;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surfaceLayer,
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(
            color: isActive ? AppColors.primary : AppColors.borderDivider,
            width: 1,
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (filter.icon != null) ...[
              Icon(
                filter.icon,
                size: 14,
                color: isActive ? Colors.white : AppColors.neutralSecondary,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              filter.label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isActive ? Colors.white : AppColors.neutralPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 5. Results Header (Showing X results for "query")
  // ─────────────────────────────────────────────────────────────
  Widget _buildResultsHeader() {
    final query = _searchController.text.trim();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.neutralSecondary,
                ),
                children: [
                  const TextSpan(text: 'Showing '),
                  TextSpan(
                    text: '${_searchResults.length}',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.neutralPrimary,
                    ),
                  ),
                  const TextSpan(text: ' results for "'),
                  TextSpan(
                    text: query,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                  const TextSpan(text: '"'),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Location badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(color: AppColors.borderDivider),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 13,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 3),
                Text(
                  'Main Campus',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutralPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 6. Area Tabs (horizontal scrollable underlined tabs)
  // ─────────────────────────────────────────────────────────────
  Widget _buildAreaTabs() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _areaTabs.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedAreaTab == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedAreaTab = index),
            child: Container(
              margin: const EdgeInsets.only(right: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (index == 0)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.explore_rounded,
                            size: 14,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.neutralSecondary,
                          ),
                        ),
                      if (index == 1)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.location_searching_rounded,
                            size: 14,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.neutralSecondary,
                          ),
                        ),
                      if (index == 2)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.restaurant_rounded,
                            size: 14,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.neutralSecondary,
                          ),
                        ),
                      Text(
                        _areaTabs[index],
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.neutralSecondary,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Active underline
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    width: isSelected ? 50 : 0,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 7. Results List (scrollable)
  // ─────────────────────────────────────────────────────────────
  Widget _buildResultsList() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 220),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        return _buildSearchResultCard(
          result: _searchResults[index],
          onFavoriteToggle: () => _toggleFavorite(index),
        );
      },
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 8. Search Result Card
  // ─────────────────────────────────────────────────────────────
  Widget _buildSearchResultCard({
    required SearchResultItem result,
    required VoidCallback onFavoriteToggle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLayer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutralPrimary.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area with badges
          Stack(
            children: [
              _buildCardImagePlaceholder(result.name),
              // Delivery time chip (bottom-left)
              Positioned(
                bottom: 10,
                left: 10,
                child: _buildDeliveryTimeBadge(result.deliveryTime),
              ),
              // Favorite button (top-right)
              Positioned(
                top: 10,
                right: 10,
                child: _buildCardFavoriteButton(
                  isFavorite: result.isFavorite,
                  onTap: onFavoriteToggle,
                ),
              ),
              // Promo badge (top-left) if present
              if (result.promoBadgeText != null)
                Positioned(
                  top: 10,
                  left: 10,
                  child: _buildPromoCardBadge(
                    text: result.promoBadgeText!,
                    bgColor: result.promoBadgeBg ?? AppColors.primary,
                    textColor:
                        result.promoBadgeTextColor ?? Colors.white,
                  ),
                ),
              // Feature badge (top-left) if present
              if (result.featureBadgeText != null &&
                  result.promoBadgeText == null)
                Positioned(
                  top: 10,
                  left: 10,
                  child: _buildFeatureCardBadge(
                    text: result.featureBadgeText!,
                    icon: result.featureBadgeIcon,
                  ),
                ),
            ],
          ),
          // Info section
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + Campus Zone tag
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        result.name,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.neutralPrimary,
                          letterSpacing: -0.2,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    _buildCampusZoneTag(result.campusZone),
                  ],
                ),
                const SizedBox(height: 4),
                // Rating, Cuisine, Delivery fee row
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: AppColors.secondary,
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${result.rating}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.neutralPrimary,
                      ),
                    ),
                    Text(
                      '(${result.reviewsCount})',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutralSecondary,
                      ),
                    ),
                    _buildDotSeparator(),
                    Text(
                      result.cuisine,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutralSecondary,
                      ),
                    ),
                    _buildDotSeparator(),
                    Text(
                      result.deliveryFee,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.neutralSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                // Matches row
                _buildMatchesRow(result.matchesText),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 9. Card Image Placeholder
  // ─────────────────────────────────────────────────────────────
  Widget _buildCardImagePlaceholder(String name) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: Container(
        height: 165,
        width: double.infinity,
        color: AppColors.surfaceContainer,
        // TODO: Replace with Image.asset or Image.network
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.restaurant_menu_rounded,
                    color: AppColors.neutralSecondary,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$name Photo',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.neutralSecondary,
                  ),
                ),
                Text(
                  '[Replace with Image]',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: AppColors.neutralSecondary.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 10. Delivery Time Badge
  // ─────────────────────────────────────────────────────────────
  Widget _buildDeliveryTimeBadge(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.access_time_rounded,
            size: 13,
            color: AppColors.neutralPrimary,
          ),
          const SizedBox(width: 4),
          Text(
            time,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.neutralPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 11. Card Favorite Button
  // ─────────────────────────────────────────────────────────────
  Widget _buildCardFavoriteButton({
    required bool isFavorite,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFavorite ? AppColors.error : AppColors.neutralPrimary,
          size: 18,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 12. Promo Badge on Card
  // ─────────────────────────────────────────────────────────────
  Widget _buildPromoCardBadge({
    required String text,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        text,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: textColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 13. Feature Badge on Card (e.g. Night Owl Pick)
  // ─────────────────────────────────────────────────────────────
  Widget _buildFeatureCardBadge({
    required String text,
    IconData? icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9999),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: AppColors.neutralPrimary),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.neutralPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 14. Campus Zone Tag
  // ─────────────────────────────────────────────────────────────
  Widget _buildCampusZoneTag(String zone) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.badgeCoralBg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        zone,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 15. Matches Row
  // ─────────────────────────────────────────────────────────────
  Widget _buildMatchesRow(String matchesText) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: AppColors.badgeCoralBg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Icon(
            Icons.local_fire_department_rounded,
            size: 12,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Matches: ',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.neutralPrimary,
                  ),
                ),
                TextSpan(
                  text: matchesText,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.neutralSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 16. Quick Discovery Bottom Sheet Panel
  // ─────────────────────────────────────────────────────────────
  Widget _buildQuickDiscoveryPanel() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
      decoration: BoxDecoration(
        color: AppColors.surfaceLayer,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutralPrimary.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle + header
            _buildQuickDiscoveryHeader(),
            if (_isQuickDiscoveryExpanded) ...[
              const SizedBox(height: 12),
              _buildRecentSearches(),
              const SizedBox(height: 16),
              _buildTrendingSearches(),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 17. Quick Discovery Header
  // ─────────────────────────────────────────────────────────────
  Widget _buildQuickDiscoveryHeader() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isQuickDiscoveryExpanded = !_isQuickDiscoveryExpanded;
        });
      },
      child: Column(
        children: [
          // Drag indicator
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.borderDivider,
              borderRadius: BorderRadius.circular(9999),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: AppColors.neutralPrimary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Quick Discovery',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.neutralPrimary,
                    ),
                  ),
                ],
              ),
              AnimatedRotation(
                turns: _isQuickDiscoveryExpanded ? 0 : 0.5,
                duration: const Duration(milliseconds: 250),
                child: const Icon(
                  Icons.keyboard_arrow_up_rounded,
                  size: 24,
                  color: AppColors.neutralSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 18. Recent Searches Section
  // ─────────────────────────────────────────────────────────────
  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'RECENT SEARCHES',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.neutralSecondary,
                letterSpacing: 0.6,
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _recentSearches.clear();
                });
              },
              child: Text(
                'Clear all',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _recentSearches.map((search) {
            return _buildSearchSuggestionChip(
              text: search,
              icon: Icons.history_rounded,
              onTap: () {
                setState(() {
                  _searchController.text = search;
                  _hasSearched = true;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 19. Trending Searches Section
  // ─────────────────────────────────────────────────────────────
  Widget _buildTrendingSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'TRENDING ON CAMPUS',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.neutralSecondary,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(width: 4),
            const Text('🔥', style: TextStyle(fontSize: 13)),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _trendingSearches.map((search) {
            return _buildSearchSuggestionChip(
              text: search,
              icon: Icons.trending_up_rounded,
              isTrending: true,
              onTap: () {
                setState(() {
                  _searchController.text = search;
                  _hasSearched = true;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 20. Search Suggestion Chip
  // ─────────────────────────────────────────────────────────────
  Widget _buildSearchSuggestionChip({
    required String text,
    required IconData icon,
    bool isTrending = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isTrending
              ? AppColors.badgeCoralBg
              : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(9999),
          border: Border.all(
            color: isTrending
                ? AppColors.primary.withValues(alpha: 0.2)
                : AppColors.borderDivider,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isTrending
                  ? AppColors.primary
                  : AppColors.neutralSecondary,
            ),
            const SizedBox(width: 5),
            Text(
              text,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isTrending
                    ? AppColors.primaryDark
                    : AppColors.neutralPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // 21. Empty State (when no search performed)
  // ─────────────────────────────────────────────────────────────
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 180),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.badgeCoralBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_rounded,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'What are you craving?',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.neutralPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Search for restaurants, dishes, or cuisines',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.neutralSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Utility: Dot Separator
  // ─────────────────────────────────────────────────────────────
  Widget _buildDotSeparator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Text(
        '•',
        style: GoogleFonts.plusJakartaSans(
          fontSize: 11,
          color: const Color(0xFFA0A0A0),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
