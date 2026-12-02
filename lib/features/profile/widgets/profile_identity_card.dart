
import 'package:flutter/material.dart';

class ProfileIdentityCard extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final ImageProvider? profileImage;
  final VoidCallback? onEdit;

  const ProfileIdentityCard({
    super.key,
    this.name = 'Mariska Thasya Alzena',
    this.email = 'Mariskathasa123@gmail.com',
    this.phone = '081237654987',
    this.profileImage,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: const Color(0xFFE7F4E5),
            backgroundImage: profileImage,
            child: profileImage == null
                ? const Icon(
                    Icons.person,
                    size: 45,
                    color: Color(0xFF57C763),
                  )
                : null,
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.5,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  phone,
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 0.5,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          IconButton(
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit_outlined,
              color: Color(0xFF45545A),
              size: 25,
            ),
          ),
        ],
      ),
    );
  }
}
