import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AchievementsPage extends StatelessWidget {
  const AchievementsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Our Achievements'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 30),
            _buildMilestones(),
            const SizedBox(height: 30),
            _buildAwardsSection(),
            const SizedBox(height: 30),
            _buildStatsSection(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: const [
        Text(
          'Proud Moments',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Celebrating our journey and accomplishments',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildMilestones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Key Milestones',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Timeline(
          children: [
            _buildTimelineItem(
              icon: FontAwesomeIcons.rocket,
              title: 'Company Founded',
              subtitle: 'January 2015',
              color: Colors.blue,
            ),
            _buildTimelineItem(
              icon: FontAwesomeIcons.users,
              title: 'First 100 Customers',
              subtitle: 'March 2016',
              color: Colors.green,
            ),
            _buildTimelineItem(
              icon: FontAwesomeIcons.trophy,
              title: 'Industry Award Won',
              subtitle: 'November 2017',
              color: Colors.orange,
            ),
            _buildTimelineItem(
              icon: FontAwesomeIcons.globe,
              title: 'Global Expansion',
              subtitle: 'June 2019',
              color: Colors.purple,
            ),
            _buildTimelineItem(
              icon: FontAwesomeIcons.star,
              title: '1 Million Users',
              subtitle: 'Today',
              color: Colors.red,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimelineItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return TimelineTile(
      indicatorStyle: IndicatorStyle(
        width: 30,
        color: color,
        iconStyle: IconStyle(
          iconData: icon,
          color: Colors.white,
        ),
      ),
      beforeLineStyle: const LineStyle(color: Colors.grey),
      endChild: Container(
        margin: const EdgeInsets.only(left: 16, bottom: 30),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAwardsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Awards & Recognition',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 0.9,
          children: [
            _buildAwardCard(
              icon: FontAwesomeIcons.award,
              title: 'Best Startup 2018',
              color: Colors.amber,
            ),
            _buildAwardCard(
              icon: FontAwesomeIcons.medal,
              title: 'Innovation Award',
              color: Colors.blue,
            ),
            _buildAwardCard(
              icon: FontAwesomeIcons.crown,
              title: 'Customer Choice',
              color: Colors.purple,
            ),
            _buildAwardCard(
              icon: FontAwesomeIcons.star,
              title: 'Top Rated App',
              color: Colors.red,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAwardCard({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: FaIcon(
              icon,
              size: 30,
              color: color,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[800]!, Colors.blue[600]!],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          const Text(
            'By The Numbers',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('50K+', 'Happy Customers'),
              _buildStatItem('100+', 'Countries Served'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('4.9', 'App Rating'),
              _buildStatItem('24/7', 'Support'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class Timeline extends StatelessWidget {
  final List<Widget> children;

  const Timeline({Key? key, required this.children}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: children,
    );
  }
}

class TimelineTile extends StatelessWidget {
  final Widget? endChild;
  final IndicatorStyle indicatorStyle;
  final LineStyle beforeLineStyle;

  const TimelineTile({
    Key? key,
    this.endChild,
    required this.indicatorStyle,
    required this.beforeLineStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: indicatorStyle.width,
              height: indicatorStyle.width,
              decoration: BoxDecoration(
                color: indicatorStyle.color,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: FaIcon(
                  indicatorStyle.iconStyle?.iconData,
                  color: indicatorStyle.iconStyle?.color,
                  size: indicatorStyle.iconStyle?.size ?? 16,
                ),
              ),
            ),
            Container(
              width: 2,
              height: 30,
              color: beforeLineStyle.color,
            ),
          ],
        ),
        if (endChild != null) Expanded(child: endChild!),
      ],
    );
  }
}

class IndicatorStyle {
  final double width;
  final Color color;
  final IconStyle? iconStyle;

  const IndicatorStyle({
    required this.width,
    required this.color,
    this.iconStyle,
  });
}

class IconStyle {
  final IconData iconData;
  final Color? color;
  final double? size;

  const IconStyle({
    required this.iconData,
    this.color,
    this.size,
  });
}

class LineStyle {
  final Color color;

  const LineStyle({required this.color});
}