import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TryOnScreen(),
  ));
}

class TryOnScreen extends StatefulWidget {
  @override
  _TryOnScreenState createState() => _TryOnScreenState();
}

class _TryOnScreenState extends State<TryOnScreen> {
  String selectedCategory = "Tops";

  // ✅ Made nullable
  String? selectedTop;
  String? selectedBottom;
  String? selectedAccessory;

  List<String> tops = [
    "assets/top1.png",
    "assets/top2.png",
    "assets/top3.png",
    "assets/top4.png",
    "assets/top5.png"
  ];

  List<String> bottoms = [
    "assets/bottom1.png",
    "assets/bottom2.png",
    "assets/bottom3.png",
    "assets/bottom4.png",
    "assets/bottom5.png"
  ];

  List<String> accessories = [
    "assets/necklace1.png",
    "assets/bangle1.png",
    "assets/necklace3.png",
    "assets/necklace4.png",
    "assets/necklace5.png"
  ];

  List<String> getItems() {
    if (selectedCategory == "Tops") return tops;
    if (selectedCategory == "Bottoms") return bottoms;
    return accessories;
  }

  void updateSelection(String item) {
    setState(() {
      if (selectedCategory == "Tops") selectedTop = item;
      else if (selectedCategory == "Bottoms") selectedBottom = item;
      else selectedAccessory = item;
    });
  }

  bool isSelected(String item) {
    return item == selectedTop ||
        item == selectedBottom ||
        item == selectedAccessory;
  }

  Widget categoryButton(String title) {
    bool selected = selectedCategory == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = title;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6),
        padding: EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? Colors.purple : Colors.white54,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget productCard(String item) {
    return Container(
      margin: EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8)
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(item, height: 80),
          ),

          SizedBox(height: 8),

          Text(
            "Item",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 4),

          Text(
            "₹999",
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 6),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () => updateSelection(item),
            child: Text(
              "Add to cart",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "AdornDon",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Adorn your style before you wear it",
              style: TextStyle(
                fontSize: 11,
                color: Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white70,
        elevation: 1,
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                // ✅ Reset to blank
                selectedTop = null;
                selectedBottom = null;
                selectedAccessory = null;
              });
            },
          )
        ],
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF5F7FA),
              Color(0xFFE4ECF7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Row(
          children: [

            // LEFT SIDEBAR
            Container(
              width: 190,
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  )
                ],
              ),
              child: Column(
                children: [

                  categoryButton("Tops"),
                  categoryButton("Bottoms"),
                  categoryButton("Accessories"),

                  SizedBox(height: 10),

                  Expanded(
                    child: GridView.builder(
                      itemCount: getItems().length,
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        childAspectRatio: 0.75,
                      ),
                      itemBuilder: (context, index) {
                        String item = getItems()[index];

                        return GestureDetector(
                          onTap: () => updateSelection(item),
                          child: productCard(item),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // RIGHT PREVIEW PANEL
            Expanded(
              child: Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                    )
                  ],
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      // Top
                      if (selectedTop != null)
                        Positioned(
                          top: 60,
                          child: AnimatedSwitcher(
                            duration: Duration(milliseconds: 300),
                            child: Image.asset(
                              selectedTop!,
                              key: ValueKey(selectedTop),
                              height: 180,
                            ),
                          ),
                        ),

                      // Bottom
                      if (selectedBottom != null)
                        Positioned(
                          top: 175,
                          child: AnimatedSwitcher(
                            duration: Duration(milliseconds: 300),
                            child: Image.asset(
                              selectedBottom!,
                              key: ValueKey(selectedBottom),
                              height: 180,
                            ),
                          ),
                        ),

                      // Accessory
                      if (selectedAccessory != null)
                        Positioned(
                          top: 75,
                          child: AnimatedSwitcher(
                            duration: Duration(milliseconds: 300),
                            child: Image.asset(
                              selectedAccessory!,
                              key: ValueKey(selectedAccessory),
                              height: 80,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}