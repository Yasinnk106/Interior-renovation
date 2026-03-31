import 'package:atelier_home/app/theme/app_theme.dart';
import 'package:atelier_home/core/models/app_models.dart';
import 'package:flutter/material.dart';

const String heroImageUrl =
    'https://images.unsplash.com/photo-1754611362309-71297e9f42fd?auto=format&fit=crop&fm=jpg&q=80&w=1600';

const List<StatusChipData> dashboardChips = [
  StatusChipData(icon: Icons.auto_awesome_rounded, label: 'Concept approved'),
  StatusChipData(icon: Icons.view_in_ar_rounded, label: '3D ready'),
  StatusChipData(icon: Icons.request_quote_rounded, label: 'Budget 72% locked'),
  StatusChipData(
    icon: Icons.event_available_rounded,
    label: 'Site visit tomorrow',
  ),
];

const List<InspirationImage> inspirationImages = [
  InspirationImage(
    title: 'Living Room Refresh',
    imageUrl:
        'https://images.unsplash.com/photo-1760072513442-9872656c1b07?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Layered shelving, sculpted lighting, and warm partitions.',
  ),
  InspirationImage(
    title: 'Bedroom Styling',
    imageUrl:
        'https://images.unsplash.com/photo-1745221847962-0397cc719b8e?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Built-ins, quiet textures, and integrated task lighting.',
  ),
  InspirationImage(
    title: 'Kitchen Remodel',
    imageUrl:
        'https://images.unsplash.com/photo-1771371282665-545256b20dca?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Timber joinery, soft daylight, and calm material transitions.',
  ),
  InspirationImage(
    title: 'Dining Light Study',
    imageUrl:
        'https://images.unsplash.com/photo-1768836180164-070b4c1a8f94?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Warm natural light, sculpted chairs, and quiet wall lighting.',
  ),
  InspirationImage(
    title: 'Architectural Stair Hall',
    imageUrl:
        'https://images.unsplash.com/photo-1768578927019-8be9eb339fb5?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Industrial staircase, wood ceiling, and double-height volume.',
  ),
  InspirationImage(
    title: 'Spa Bathroom Detail',
    imageUrl:
        'https://images.unsplash.com/photo-1744974256542-2e224a0fdeaf?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Wood slats, recessed lighting, and a crisp minimalist bathroom.',
  ),
  InspirationImage(
    title: 'Home Office Nook',
    imageUrl:
        'https://images.unsplash.com/photo-1766330977451-de1b64b5e641?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    caption: 'Built-in shelving, compact workspace, and soft timber finishes.',
  ),
  InspirationImage(
    title: 'Curated Living Composition',
    imageUrl:
        'https://unsplash.com/photos/tIgnjxFh720/download?force=true&w=1400',
    caption: 'Neutral seating, layered textures, and a calm premium lounge.',
  ),
  InspirationImage(
    title: 'Library Lounge',
    imageUrl:
        'https://unsplash.com/photos/IDAsplMgG7A/download?force=true&w=1400',
    caption: 'Display shelving, warm timber, and a polished hosting corner.',
  ),
  InspirationImage(
    title: 'Bedroom Built-In Suite',
    imageUrl:
        'https://unsplash.com/photos/lW_sTyEg6mM/download?force=true&w=1400',
    caption: 'Integrated desk, millwork storage, and hotel-like restraint.',
  ),
  InspirationImage(
    title: 'Oak Kitchen Renovation',
    imageUrl:
        'https://unsplash.com/photos/7PTnAE1DK4k/download?force=true&w=1400',
    caption: 'Natural cabinetry, long sightlines, and a brighter cooking core.',
  ),
  InspirationImage(
    title: 'Dining Room Balance',
    imageUrl:
        'https://unsplash.com/photos/raTBX-Mo4x8/download?force=true&w=1400',
    caption: 'Refined dining lines with warm daylight and calm contrast.',
  ),
  InspirationImage(
    title: 'Staircase Volume Detail',
    imageUrl:
        'https://unsplash.com/photos/Cnm6vT8g27M/download?force=true&w=1400',
    caption: 'Architectural timber ceilings and a more dramatic vertical flow.',
  ),
  InspirationImage(
    title: 'Bathroom Stone Reset',
    imageUrl:
        'https://unsplash.com/photos/4QR3QJMxHj8/download?force=true&w=1400',
    caption: 'Minimal fixtures, soft stone, and a renovation-ready bathroom mood.',
  ),
  InspirationImage(
    title: 'Study Joinery Corner',
    imageUrl:
        'https://unsplash.com/photos/BbygXuoIrW8/download?force=true&w=1400',
    caption: 'Custom shelving, compact work surfaces, and elevated home office planning.',
  ),
  InspirationImage(
    title: 'Sunlit Rooftop Lounge',
    imageUrl:
        'https://unsplash.com/photos/lla3HZ5Sgm8/download?force=true&w=1400',
    caption: 'Indoor-outdoor daylight, large glazing, and a more expansive living mood.',
  ),
  InspirationImage(
    title: 'Open Kitchen Daylight',
    imageUrl:
        'https://unsplash.com/photos/YC-TOvwaj4Y/download?force=true&w=1400',
    caption: 'Natural light, kitchen island zoning, and a polished family-living layout.',
  ),
  InspirationImage(
    title: 'Contemporary White Kitchen',
    imageUrl:
        'https://unsplash.com/photos/dFq_JZ5gAR4/download?force=true&w=1400',
    caption: 'Bright surfaces, clean cabinetry lines, and a premium renovation finish.',
  ),
  InspirationImage(
    title: 'Elegant Living Hall',
    imageUrl:
        'https://unsplash.com/photos/-QCjahEjubY/download?force=true&w=1400',
    caption: 'Statement lighting, rich shelving, and a more formal luxury entertaining space.',
  ),
  InspirationImage(
    title: 'Open-Plan Family Room',
    imageUrl:
        'https://unsplash.com/photos/AACIn0eII7g/download?force=true&w=1400',
    caption: 'A warmer open-plan composition with layered decor and refined furniture styling.',
  ),
  InspirationImage(
    title: 'Bathroom Vanity Upgrade',
    imageUrl:
        'https://unsplash.com/photos/Qy7MWfpXpak/download?force=true&w=1400',
    caption: 'Vanity lighting, stone textures, and a cleaner upscale bathroom direction.',
  ),
];

const List<InspirationImage> renovationShowcaseImages = [
  InspirationImage(
    title: 'Kitchen Upgrade Direction',
    imageUrl:
        'https://unsplash.com/photos/7PTnAE1DK4k/download?force=true&w=1400',
    caption: 'Cabinet refresh, daylight optimization, and cleaner circulation.',
  ),
  InspirationImage(
    title: 'Bathroom Renewal',
    imageUrl:
        'https://unsplash.com/photos/fTcI7Ji5k2Q/download?force=true&w=1400',
    caption: 'A spa-like remodel language for compact and premium baths.',
  ),
  InspirationImage(
    title: 'Living Room Restyle',
    imageUrl:
        'https://unsplash.com/photos/tIgnjxFh720/download?force=true&w=1400',
    caption: 'Soft furnishing updates and a lighter, more refined room identity.',
  ),
  InspirationImage(
    title: 'Joinery Workspace Retrofit',
    imageUrl:
        'https://unsplash.com/photos/BbygXuoIrW8/download?force=true&w=1400',
    caption: 'Custom work zones and storage systems for high-function rooms.',
  ),
  InspirationImage(
    title: 'Stair and Hall Refresh',
    imageUrl:
        'https://unsplash.com/photos/yBN45P8QDtA/download?force=true&w=1400',
    caption: 'Feature ceilings, circulation drama, and better arrival moments.',
  ),
  InspirationImage(
    title: 'Bedroom Millwork Update',
    imageUrl:
        'https://unsplash.com/photos/lW_sTyEg6mM/download?force=true&w=1400',
    caption: 'Built-in wardrobes, desk integration, and calmer sleep zones.',
  ),
  InspirationImage(
    title: 'Kitchen Island Refresh',
    imageUrl:
        'https://unsplash.com/photos/hHgiPonlpw0/download?force=true&w=1400',
    caption: 'Natural cabinetry and better light flow for a more premium everyday kitchen.',
  ),
  InspirationImage(
    title: 'Double Vanity Update',
    imageUrl:
        'https://unsplash.com/photos/ZGUtbYmOGZE/download?force=true&w=1400',
    caption: 'A polished bathroom renovation language with stronger storage and symmetry.',
  ),
];

const List<InspirationImage> renovationProgressImages = [
  InspirationImage(
    title: 'Framing Walkthrough',
    imageUrl:
        'https://unsplash.com/photos/J2AdfKkDY5s/download?force=true&w=1400',
    caption: 'Exposed framing and structural review during the early interior renovation phase.',
  ),
  InspirationImage(
    title: 'On-Site Room Prep',
    imageUrl:
        'https://unsplash.com/photos/ASdhDgFJMxU/download?force=true&w=1400',
    caption: 'Tools, ladders, and stripped-back walls during active construction planning.',
  ),
  InspirationImage(
    title: 'Stair Core Build Stage',
    imageUrl:
        'https://unsplash.com/photos/NyHEtNG2Pok/download?force=true&w=1400',
    caption: 'A transition-stage stair core before final finishes and detailing are installed.',
  ),
  InspirationImage(
    title: 'Fit-Out Preparation',
    imageUrl:
        'https://unsplash.com/photos/NBd11uHwGho/download?force=true&w=1400',
    caption: 'A practical renovation setup before joinery, paint, and final styling are completed.',
  ),
];

const List<RoomConcept> roomConcepts = [
  RoomConcept(
    title: 'Open Living Studio',
    imageUrl:
        'https://images.unsplash.com/photo-1760072513442-9872656c1b07?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    detail: '3D staging, spatial flow, and palette experiments.',
  ),
  RoomConcept(
    title: 'Calm Sleep Suite',
    imageUrl:
        'https://images.unsplash.com/photo-1745221847962-0397cc719b8e?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    detail: 'Wardrobe wall, integrated desk, and textile tuning.',
  ),
  RoomConcept(
    title: 'Natural Kitchen Core',
    imageUrl:
        'https://images.unsplash.com/photo-1771371282665-545256b20dca?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    detail: 'Appliance zoning, timber finishes, and daylight mapping.',
  ),
  RoomConcept(
    title: 'Dining Pavilion',
    imageUrl:
        'https://images.unsplash.com/photo-1768836180164-070b4c1a8f94?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    detail: 'Shadow play, wall sconces, and a high-end dining composition.',
  ),
  RoomConcept(
    title: 'Work From Home Library',
    imageUrl:
        'https://images.unsplash.com/photo-1766330977451-de1b64b5e641?auto=format&fit=crop&fm=jpg&q=80&w=1400',
    detail: 'Compact library wall, writing desk, and calm studio nook.',
  ),
  RoomConcept(
    title: 'Reception Lounge Suite',
    imageUrl:
        'https://unsplash.com/photos/IDAsplMgG7A/download?force=true&w=1400',
    detail: 'Shelving wall, tonal seating, and premium host-ready styling.',
  ),
  RoomConcept(
    title: 'Custom Bath Retreat',
    imageUrl:
        'https://unsplash.com/photos/4QR3QJMxHj8/download?force=true&w=1400',
    detail: 'Stone palette, lighting hierarchy, and wellness-focused detailing.',
  ),
  RoomConcept(
    title: 'Joinery Study Retrofit',
    imageUrl:
        'https://unsplash.com/photos/BbygXuoIrW8/download?force=true&w=1400',
    detail: 'Task lighting, shelf rhythm, and efficient workspace planning.',
  ),
  RoomConcept(
    title: 'Sunlit Entertaining Loft',
    imageUrl:
        'https://unsplash.com/photos/AACIn0eII7g/download?force=true&w=1400',
    detail: 'Open-plan seating, light layering, and an elevated hosting layout.',
  ),
  RoomConcept(
    title: 'Daylight Kitchen Suite',
    imageUrl:
        'https://unsplash.com/photos/YC-TOvwaj4Y/download?force=true&w=1400',
    detail: 'Island planning, circulation clarity, and a brighter kitchen-living concept.',
  ),
  RoomConcept(
    title: 'Vanity-Led Bath Upgrade',
    imageUrl:
        'https://unsplash.com/photos/Qy7MWfpXpak/download?force=true&w=1400',
    detail: 'Mirror lighting, storage, and stone-led detailing for premium bath remodels.',
  ),
];

const List<BudgetLine> budgetLines = [
  BudgetLine(title: 'Civil and carpentry', amount: '\$12,400', progress: 0.82),
  BudgetLine(
    title: 'Materials and finishes',
    amount: '\$8,150',
    progress: 0.67,
  ),
  BudgetLine(title: 'Furniture and styling', amount: '\$5,900', progress: 0.58),
];

const List<TimelineStep> timelineSteps = [
  TimelineStep(
    title: 'Discovery and site measure',
    caption: 'Consultation notes, photos, and room dimensions locked.',
    date: 'Mar 28',
    isComplete: true,
  ),
  TimelineStep(
    title: '3D concepts and revisions',
    caption: 'Primary concept approved, alternate palette still open.',
    date: 'Apr 02',
    isComplete: true,
  ),
  TimelineStep(
    title: 'Material and contractor lock',
    caption: 'Vendor board finalization and site scheduling.',
    date: 'Apr 09',
    isComplete: false,
  ),
  TimelineStep(
    title: 'Execution and inspections',
    caption: 'Milestone QA, snag list, and handover pack.',
    date: 'Apr 18',
    isComplete: false,
  ),
];

const List<TaskItem> vendorTasks = [
  TaskItem(
    title: 'Italian oak veneer samples',
    caption: 'Vendor coordination platform awaiting courier confirmation.',
    status: 'In transit',
  ),
  TaskItem(
    title: 'Pendant lighting compatibility',
    caption: 'Smart home integration check for dimmer scenes.',
    status: 'Under review',
  ),
  TaskItem(
    title: 'Sustainable countertop swap',
    caption: 'Recycled composite option priced against quartz.',
    status: 'Quote ready',
  ),
];

const List<TaskItem> supportTickets = [
  TaskItem(
    title: 'Wardrobe hinge alignment',
    caption: 'Post-service support request scheduled for technician revisit.',
    status: 'Booked',
  ),
  TaskItem(
    title: 'Sofa warranty card',
    caption: 'Warranty management bundle synced to the project vault.',
    status: 'Stored',
  ),
  TaskItem(
    title: 'Lighting efficiency tune-up',
    caption: 'Energy efficiency analysis suggested lower lux in lounge zone.',
    status: 'Suggested',
  ),
];

const List<AppFeature> allFeatures = [
  AppFeature(
    title: 'Designer consultation',
    description:
        'Book designers, share room briefs, and capture kickoff decisions.',
    icon: Icons.design_services_rounded,
    tint: AppColors.accent,
    area: FeatureArea.studio,
  ),
  AppFeature(
    title: '3D visualization',
    description:
        'Review immersive room concepts, compare iterations, and approve revisions.',
    icon: Icons.layers_rounded,
    tint: AppColors.slate,
    area: FeatureArea.studio,
  ),
  AppFeature(
    title: 'Material selection',
    description:
        'Compare finishes, durability, lead times, and tactile material stories.',
    icon: Icons.texture_rounded,
    tint: AppColors.olive,
    area: FeatureArea.sourcing,
  ),
  AppFeature(
    title: 'Cost estimation',
    description:
        'Track room-level estimates, alternates, and contingency ranges.',
    icon: Icons.request_quote_rounded,
    tint: AppColors.rose,
    area: FeatureArea.execution,
  ),
  AppFeature(
    title: 'Project timeline',
    description:
        'Manage milestone dependencies, site schedules, and approval dates.',
    icon: Icons.timeline_rounded,
    tint: AppColors.slate,
    area: FeatureArea.execution,
  ),
  AppFeature(
    title: 'Contractor hiring',
    description:
        'Shortlist contractors, compare portfolios, and assign the final team.',
    icon: Icons.handshake_rounded,
    tint: AppColors.accent,
    area: FeatureArea.execution,
  ),
  AppFeature(
    title: 'Quality inspection',
    description: 'Log QA checklists, issue photos, and snag resolution status.',
    icon: Icons.verified_user_rounded,
    tint: AppColors.olive,
    area: FeatureArea.execution,
  ),
  AppFeature(
    title: 'Warranty management',
    description:
        'Store warranty cards, invoices, manuals, and claim timelines.',
    icon: Icons.workspace_premium_rounded,
    tint: AppColors.slate,
    area: FeatureArea.care,
  ),
  AppFeature(
    title: 'Furniture sourcing',
    description:
        'Source designer-approved furniture packages that match room concepts.',
    icon: Icons.chair_alt_rounded,
    tint: AppColors.accent,
    area: FeatureArea.sourcing,
  ),
  AppFeature(
    title: 'Post-service support',
    description:
        'Raise issues after handover and keep all service follow-ups in one place.',
    icon: Icons.support_agent_rounded,
    tint: AppColors.rose,
    area: FeatureArea.care,
  ),
  AppFeature(
    title: 'AI-powered design suggestions',
    description:
        'Generate palette, layout, and styling suggestions from room context and taste.',
    icon: Icons.auto_awesome_rounded,
    tint: AppColors.accent,
    area: FeatureArea.studio,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Virtual reality walkthroughs',
    description:
        'Preview headset-ready tours and immersive concept handoff links.',
    icon: Icons.vrpano_rounded,
    tint: AppColors.slate,
    area: FeatureArea.studio,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Augmented reality preview',
    description:
        'Place furniture and design elements directly into the live room view.',
    icon: Icons.view_in_ar_rounded,
    tint: AppColors.olive,
    area: FeatureArea.studio,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Smart home integration',
    description:
        'Coordinate scenes, lighting controls, and compatible connected devices.',
    icon: Icons.home_max_rounded,
    tint: AppColors.rose,
    area: FeatureArea.sourcing,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Sustainable material sourcing',
    description:
        'Filter materials by recycled content, certifications, and carbon profile.',
    icon: Icons.eco_rounded,
    tint: AppColors.olive,
    area: FeatureArea.sourcing,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Project management dashboard',
    description:
        'Surface blockers, approvals, burn, and delivery confidence across the project.',
    icon: Icons.dashboard_customize_rounded,
    tint: AppColors.slate,
    area: FeatureArea.execution,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Vendor coordination platform',
    description:
        'Track vendor tasks, samples, deliveries, and fulfillment dependencies.',
    icon: Icons.hub_rounded,
    tint: AppColors.accent,
    area: FeatureArea.sourcing,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Budget tracking automation',
    description:
        'Auto-flag estimate variance and keep spend visibility current.',
    icon: Icons.auto_graph_rounded,
    tint: AppColors.rose,
    area: FeatureArea.execution,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Energy efficiency analysis',
    description:
        'Recommend efficient lighting, appliances, and envelope upgrades.',
    icon: Icons.energy_savings_leaf_rounded,
    tint: AppColors.olive,
    area: FeatureArea.care,
    isAdvanced: true,
  ),
  AppFeature(
    title: 'Client preference learning',
    description:
        'Learn preferred materials, brands, and budgets from approvals over time.',
    icon: Icons.psychology_alt_rounded,
    tint: AppColors.accent,
    area: FeatureArea.studio,
    isAdvanced: true,
  ),
];

List<AppFeature> featuresForArea(FeatureArea area) {
  return allFeatures
      .where((feature) => feature.area == area)
      .toList(growable: false);
}
