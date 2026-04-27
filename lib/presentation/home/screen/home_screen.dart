import 'package:flutter/material.dart';
import 'package:flutter_batch13/core/app_strings.dart';
import 'package:flutter_batch13/core/youtube_urls.dart';
import 'package:flutter_batch13/presentation/home/widgets/youtube_nav_tile.dart';

import '../../../core/app_colors.dart';




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void  _openUrl (String title, String url){
    //Navigator.push(context, MaterialPageRoute(builder: builder))
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: AppColors.youtubePrimary,
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: AppColors.chipSelected,
              ), // Icon
            ), // Container
            SizedBox(width: 8,),
            Text(AppStrings.appName,
              style: TextStyle(color: AppColors.iconDefault, fontSize: 18),),

          ],
        ), // Row

        actions: [
          IconButton(onPressed:(){},icon:const Icon(Icons.search),),
          IconButton(onPressed: (){}, icon:Icon(Icons.notifications),),

        ],
      ), // AppBar
      body: Column(
        children: [Expanded (child:_buildNavList()),

        ],
      )
    );
  }


Widget _buildNavList (){
  return ListView(
    children: [
      _buildSectionListHeader(AppStrings.sectionBrowse),
      YoutubeNavTile(
        icon: Icons.home_rounded,
        label:AppStrings.navHome,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),


      //_buildSectionListHeader(AppStrings.sectionBrowse),
      YoutubeNavTile(
        icon: Icons.play_arrow_outlined,
        label:AppStrings.navShorts,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),


      YoutubeNavTile(
        icon: Icons.subscriptions_rounded,
        label:AppStrings.navSubscriptions,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),

      YoutubeNavTile(
        icon: Icons.explore_rounded,
        label:AppStrings.navExplore,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),


      YoutubeNavTile(
        icon: Icons.trending_up_rounded,
        label:AppStrings.navTrending,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),
     Divider(color:AppColors.divider , height: 1, indent: 16, endIndent: 16,),
      _buildSectionListHeader(AppStrings.sectionLibrary),

      YoutubeNavTile(
        icon: Icons.history_rounded,
        label:AppStrings.navHistory,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),
      YoutubeNavTile(
        icon: Icons.watch_later_outlined,
        label:AppStrings.navWatchLater,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),
      YoutubeNavTile(
        icon: Icons.thumb_up_outlined,
        label:AppStrings.navLikedVideos,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),

      const  Divider(color:AppColors.divider , height: 1, indent: 16, endIndent: 16,),
      _buildSectionListHeader(AppStrings.sectionMore),

      YoutubeNavTile(
        icon: Icons.settings_rounded,
        label:AppStrings.navSettings,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),
      YoutubeNavTile(
        icon: Icons.help_rounded,
        label:AppStrings.navHelp,
        onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home),
      ),



    ],
  );
}

Widget _buildSectionListHeader (String title){
  return  Padding(
    padding: const EdgeInsets.only(left: 16,top: 16, bottom: 16),
    child: Text(
    title,
      style: TextStyle(
        color: AppColors.textHint,
        fontSize: 12,
        fontWeight: .w600,
      ),),
  );
}


}