import 'package:flutter/material.dart';
class Demopage extends StatelessWidget {
  // final Color color;
  // final String title;
  // final String textToCopy;
  // final bool isFavorite;
  // final VoidCallback onToggleFavorite;

  const Demopage({
    super.key,
    // required this.color,
    // required this.title,
    // required this.textToCopy,
    // required this.isFavorite,
    // required this.onToggleFavorite,
  });

  // void copyToClipboard(BuildContext context) {
  //   Clipboard.setData(ClipboardData(text: textToCopy));
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(content: Text('Text copied to clipboard')),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
      Container(
            height: 200,
            width: double.infinity,
            color: Colors.pinkAccent,
            child: Stack(
              children: [
                Positioned(
                  left: 40,
                  top: 70,
                  child: Row(
                    children: [
                   IconButton(onPressed: (){
                    Navigator.pop(context);
                   }, icon: Icon(Icons.arrow_back)),
 SizedBox(width: 40,),


                    ],
                  ),
                ),
             
              ],
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Spacer(),
                  Text("hello how are you"),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Use passed-in favorite toggle
                        IconButton(
                          onPressed: () {
                            
                          },
                          icon: Icon(Icons.favorite_border_outlined),
                          // onPressed: onToggleFavorite,
                          // icon: Icon(
                          //   isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
                          //   color: isFavorite ? Colors.red : Colors.black,
                          // ),
                        ),
                        IconButton(
                          onPressed: () {
                            
                          },
                          icon: Icon(Icons.copy_all_outlined),
                          // onPressed: () => copyToClipboard(context),
                          // icon: Icon(Icons.copy_all_outlined),
                          // color: Colors.black,
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.share_outlined),
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
