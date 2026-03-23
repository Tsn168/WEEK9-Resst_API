import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../model/songs/song.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LibraryViewModel>();
    final List<Song> songs = viewModel.songs;

    if (songs.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        final song = songs[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(song.imageUrl),
            child: song.imageUrl.isEmpty ? const Icon(Icons.music_note) : null,
          ),
          title: Text(song.title),
          subtitle: Text('Artist ID: ${song.artistId}'),
        );
      },
    );
  }
}
