import 'package:flutter/material.dart';

void main() {
  runApp(HospitalsApp());
}

class HospitalsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HospitalsScreen(),
    );
  }
}

class HospitalsScreen extends StatelessWidget {
  final List<Map<String, String>> hospitals = [
    {
      'name': 'Mayo Clinic',
      'country': 'USA',
      'city': 'Rochester',
      'image':
          'https://media.istockphoto.com/id/2172396714/photo/rochester-minnesota-usa-cityscape-over-the-zumbro-river.webp?a=1&b=1&s=612x612&w=0&k=20&c=NizkU5tt_ajn2YXdtwe-GbVWUB3DJSG8dB8D4jXv1j8=',
    },
    {
      'name': 'Cleveland Clinic',
      'country': 'USA',
      'city': 'Cleveland',
      'image':
          'https://media.istockphoto.com/id/2172396606/photo/rochester-minnesota-usa-cityscape-on-the-zumbro-river.webp?a=1&b=1&s=612x612&w=0&k=20&c=DrHCECYB1pPyGB5uwlniJh6tX_emnGFc2SaHpYswW9M=',
    },
    {
      'name': 'Toronto General Hospital',
      'country': 'Canada',
      'city': 'Toronto',
      'image':
          'https://media.istockphoto.com/id/1368538030/photo/rochester-skyline-aerial-view.webp?a=1&b=1&s=612x612&w=0&k=20&c=ObLR_9T6Q3Wb2MLZfqrxPThPuVExYxShwya1mniLMBY=',
    },
    {
      'name': 'St Thomas’ Hospital',
      'country': 'UK',
      'city': 'London',
      'image':
          'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Sydney Hospital',
      'country': 'Australia',
      'city': 'Sydney',
      'image':
          'https://plus.unsplash.com/premium_photo-1673988726931-127584121c34?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Mumbai’s Lilavati Hospital',
      'country': 'India',
      'city': 'Mumbai',
      'image':
          'https://images.unsplash.com/photo-1618897032718-6994cfb240f2?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Singapore General Hospital',
      'country': 'Singapore',
      'city': 'Singapore',
      'image':
          'https://images.unsplash.com/photo-1495202337139-e865ed70fcd4?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Sheikh Shakhbout Medical City',
      'country': 'UAE',
      'city': 'Abu Dhabi',
      'image':
          'https://images.unsplash.com/photo-1663049964804-fe2e622d2f76?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'University of Tokyo Hospital',
      'country': 'Japan',
      'city': 'Tokyo',
      'image':
          'https://images.unsplash.com/photo-1695059963363-01b3b528433c?w=900&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Seoul National University Hospital',
      'country': 'South Korea',
      'city': 'Seoul',
      'image':
          'https://plus.unsplash.com/premium_photo-1681843129112-f7d11a2f17e3?w=500&auto=format&fit=crop&q=60',
    },
    {
      'name': 'Charité - Universitätsmedizin Berlin',
      'country': 'Germany',
      'city': 'Berlin',
      'image':
          'https://images.unsplash.com/photo-1640543345836-b7188b3dcb13?w=900&auto=format&fit=crop&q=60',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hospitals Around the World'),
        backgroundColor: const Color.fromARGB(255, 53, 218, 182),
      ),
      body: ListView.builder(
        itemCount: hospitals.length,
        itemBuilder: (context, index) {
          return HospitalCard(
            name: hospitals[index]['name']!,
            country: hospitals[index]['country']!,
            city: hospitals[index]['city']!,
            imageUrl: hospitals[index]['image']!,
          );
        },
      ),
    );
  }
}

class HospitalCard extends StatelessWidget {
  final String name;
  final String country;
  final String city;
  final String imageUrl;

  const HospitalCard({
    required this.name,
    required this.country,
    required this.city,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.network(
              imageUrl,
              height: 100,
              width: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 120,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: const Center(child: Text('Image not available')),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$city, $country',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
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
