# Phase 3.1 - Firestore Database Setup Guide

## Collection Initialization

To populate your Firestore database with sample guides and tours data, follow this guide.

---

## 1. GUIDES Collection Setup

### Navigate to Firestore Console
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select project: `vrindago-project`
3. Go to Firestore Database
4. Create collection: `guides`

### Add Sample Guides

#### Guide 1: Rajesh Kumar
```
Collection: guides
Document ID: guide_001

{
  "id": "guide_001",
  "name": "Rajesh Kumar",
  "profileImageUrl": "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400",
  "specialization": "Temple Rituals & History",
  "rating": 4.8,
  "reviewCount": 156,
  "languages": ["Hindi", "English", "Sanskrit"],
  "pricePerHour": 1500,
  "experience": 12,
  "description": "Experienced guide specializing in temple rituals and Vrindavan's spiritual history. Over 1200 successful tours.",
  "certifications": ["Vedic Scholar", "Licensed Tour Guide"],
  "isAvailable": true,
  "phone": "+91-9876543210",
  "website": "https://rajeshguide.example.com",
  "tourTypes": ["Temple Rituals", "History", "Spiritual"],
  "totalToursCompleted": 1240,
  "reviews": [
    {
      "name": "Priya Singh",
      "rating": 5,
      "comment": "Excellent guide! Very knowledgeable about temples."
    },
    {
      "name": "Amit Patel",
      "rating": 5,
      "comment": "Best tour experience in Vrindavan!"
    },
    {
      "name": "Sarah Johnson",
      "rating": 4,
      "comment": "Great insights into spiritual practices."
    }
  ],
  "createdAt": "2024-01-15T10:30:00Z"
}
```

#### Guide 2: Priya Sharma
```
Collection: guides
Document ID: guide_002

{
  "id": "guide_002",
  "name": "Priya Sharma",
  "profileImageUrl": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400",
  "specialization": "Yoga & Spiritual Wellness",
  "rating": 4.9,
  "reviewCount": 203,
  "languages": ["Hindi", "English", "French"],
  "pricePerHour": 1200,
  "experience": 8,
  "description": "Certified yoga instructor and spiritual guide. Specializes in pranayama and meditation practices.",
  "certifications": ["Yoga Instructor", "Ayurveda Practitioner"],
  "isAvailable": true,
  "phone": "+91-9876543211",
  "website": "https://priyayoga.example.com",
  "tourTypes": ["Yoga", "Meditation", "Wellness"],
  "totalToursCompleted": 892,
  "reviews": [
    {
      "name": "Emma Wilson",
      "rating": 5,
      "comment": "Transformative yoga sessions!"
    },
    {
      "name": "Rahul Verma",
      "rating": 5,
      "comment": "Perfect blend of spirituality and wellness."
    }
  ],
  "createdAt": "2024-02-10T14:20:00Z"
}
```

#### Guide 3: Vikram Singh
```
Collection: guides
Document ID: guide_003

{
  "id": "guide_003",
  "name": "Vikram Singh",
  "profileImageUrl": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400",
  "specialization": "Adventure & Nature Trekking",
  "rating": 4.7,
  "reviewCount": 124,
  "languages": ["Hindi", "English"],
  "pricePerHour": 1800,
  "experience": 15,
  "description": "Adventure specialist with expertise in trekking routes around Vrindavan region.",
  "certifications": ["Adventure Sports Guide", "Mountain Safety"],
  "isAvailable": true,
  "phone": "+91-9876543212",
  "website": null,
  "tourTypes": ["Trekking", "Nature", "Adventure"],
  "totalToursCompleted": 567,
  "reviews": [
    {
      "name": "Michael Brown",
      "rating": 5,
      "comment": "Thrilling and safe trekking experience!"
    }
  ],
  "createdAt": "2024-03-05T09:15:00Z"
}
```

#### Guide 4: Anjali Devi
```
Collection: guides
Document ID: guide_004

{
  "id": "guide_004",
  "name": "Anjali Devi",
  "profileImageUrl": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400",
  "specialization": "Cultural Heritage & Tradition",
  "rating": 4.6,
  "reviewCount": 89,
  "languages": ["Hindi", "English", "Bengali"],
  "pricePerHour": 1300,
  "experience": 10,
  "description": "Expert in Vrindavan's cultural traditions and local customs.",
  "certifications": ["Cultural Anthropologist"],
  "isAvailable": false,
  "phone": "+91-9876543213",
  "website": null,
  "tourTypes": ["Culture", "Tradition", "History"],
  "totalToursCompleted": 423,
  "reviews": [],
  "createdAt": "2024-04-01T11:45:00Z"
}
```

---

## 2. TOURS Collection Setup

### Create Collection: `tours`

#### Tour 1: Radha Krishna Temple Complete Experience
```
Collection: tours
Document ID: tour_001

{
  "id": "tour_001",
  "guideId": "guide_001",
  "guideName": "Rajesh Kumar",
  "title": "Complete Vrindavan Heritage Tour",
  "description": "Experience the spiritual heart of Vrindavan with visits to the most sacred temples and ancient sites.",
  "imageUrl": "https://images.unsplash.com/photo-1548013146-72e7d2a63554?w=600",
  "rating": 4.9,
  "reviewCount": 234,
  "category": "Spiritual",
  "durationHours": 6,
  "pricePerPerson": 2500,
  "maxGroupSize": 10,
  "minGroupSize": 2,
  "languages": ["Hindi", "English"],
  "highlights": [
    "Radha-Krishna Temple",
    "Banke Bihari Temple",
    "Sacred Yamuna Ghats",
    "Ancient Temples Tour",
    "Traditional Aarti Ceremony"
  ],
  "includedItems": [
    "Breakfast",
    "Water bottle",
    "Temple entry pass",
    "Guided commentary"
  ],
  "difficultyLevel": "Easy",
  "includesTransport": true,
  "includesMeal": true,
  "departureTime": "08:00 AM",
  "returnTime": "02:00 PM",
  "isAvailable": true,
  "totalToursOffered": 324,
  "createdAt": "2024-01-20T08:00:00Z"
}
```

#### Tour 2: Yoga & Meditation Sunrise Session
```
Collection: tours
Document ID: tour_002

{
  "id": "tour_002",
  "guideId": "guide_002",
  "guideName": "Priya Sharma",
  "title": "Sunrise Yoga & Meditation Retreat",
  "description": "Begin your day with guided yoga and meditation by the banks of the Yamuna River.",
  "imageUrl": "https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=600",
  "rating": 4.8,
  "reviewCount": 167,
  "category": "Wellness",
  "durationHours": 3,
  "pricePerPerson": 800,
  "maxGroupSize": 15,
  "minGroupSize": 2,
  "languages": ["Hindi", "English", "French"],
  "highlights": [
    "Sunrise by Yamuna River",
    "Guided Yoga Session",
    "Pranayama (Breathing Exercises)",
    "Meditation Practice",
    "Light Vegetarian Breakfast"
  ],
  "includedItems": [
    "Yoga mat",
    "Meditation cushion",
    "Herbal tea",
    "Light breakfast"
  ],
  "difficultyLevel": "Easy",
  "includesTransport": false,
  "includesMeal": true,
  "departureTime": "05:30 AM",
  "returnTime": "08:30 AM",
  "isAvailable": true,
  "totalToursOffered": 156,
  "createdAt": "2024-01-25T06:00:00Z"
}
```

#### Tour 3: Adventure Trek to Ancient Ruins
```
Collection: tours
Document ID: tour_003

{
  "id": "tour_003",
  "guideId": "guide_003",
  "guideName": "Vikram Singh",
  "title": "Vrindavan Jungle Trek & Ancient Ruins",
  "description": "An exciting trekking adventure through forests to discover ancient ruins and hidden temples.",
  "imageUrl": "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600",
  "rating": 4.7,
  "reviewCount": 95,
  "category": "Adventure",
  "durationHours": 8,
  "pricePerPerson": 3500,
  "maxGroupSize": 8,
  "minGroupSize": 3,
  "languages": ["Hindi", "English"],
  "highlights": [
    "Forest Trekking",
    "Ancient Ruins Exploration",
    "Hidden Temple Discovery",
    "Wildlife Spotting",
    "Panoramic Views"
  ],
  "includedItems": [
    "Trekking equipment",
    "First aid kit",
    "Lunch package",
    "Water and snacks",
    "Safety gear"
  ],
  "difficultyLevel": "Moderate",
  "includesTransport": true,
  "includesMeal": true,
  "departureTime": "07:00 AM",
  "returnTime": "04:00 PM",
  "isAvailable": true,
  "totalToursOffered": 87,
  "createdAt": "2024-02-01T07:00:00Z"
}
```

#### Tour 4: Evening Temple Exploration
```
Collection: tours
Document ID: tour_004

{
  "id": "tour_004",
  "guideId": "guide_004",
  "guideName": "Anjali Devi",
  "title": "Evening Temple & Cultural Heritage Tour",
  "description": "Explore lesser-known temples and learn about Vrindavan's rich cultural traditions.",
  "imageUrl": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600",
  "rating": 4.5,
  "reviewCount": 62,
  "category": "Cultural",
  "durationHours": 4,
  "pricePerPerson": 1800,
  "maxGroupSize": 12,
  "minGroupSize": 2,
  "languages": ["Hindi", "English", "Bengali"],
  "highlights": [
    "Lesser-known temples",
    "Cultural traditions",
    "Local craftsmen visits",
    "Evening Aarti",
    "Local cuisine tasting"
  ],
  "includedItems": [
    "Cultural guide",
    "Snacks",
    "Local refreshments"
  ],
  "difficultyLevel": "Easy",
  "includesTransport": true,
  "includesMeal": false,
  "departureTime": "04:00 PM",
  "returnTime": "08:00 PM",
  "isAvailable": false,
  "totalToursOffered": 45,
  "createdAt": "2024-02-10T16:00:00Z"
}
```

---

## 3. SERVICE_BOOKINGS Collection Setup

### Create Collection: `service_bookings`

#### Booking 1: Guide Booking (Sample)
```
Collection: service_bookings
Document ID: booking_001

{
  "id": "booking_001",
  "serviceId": "guide_001",
  "serviceType": "guide",
  "userId": "user_123",
  "userName": "Ramesh Singh",
  "userEmail": "ramesh@example.com",
  "guideName": "Rajesh Kumar",
  "bookingDate": "2024-12-25T10:00:00Z",
  "numberOfPeople": 1,
  "pricePerPerson": 1500,
  "totalPrice": 1500,
  "status": "confirmed",
  "paymentStatus": "completed",
  "bookedAt": "2024-12-15T14:30:00Z",
  "specialRequests": "Language preference: English",
  "confirmationNumber": "VRN-GUIDE-001-2024",
  "serviceProviderNotes": "Guest prefers photo stops"
}
```

#### Booking 2: Tour Booking (Sample)
```
Collection: service_bookings
Document ID: booking_002

{
  "id": "booking_002",
  "serviceId": "tour_001",
  "serviceType": "tour",
  "userId": "user_124",
  "userName": "Priya Sharma",
  "userEmail": "priya@example.com",
  "guideName": "Rajesh Kumar",
  "bookingDate": "2024-12-28T08:00:00Z",
  "numberOfPeople": 5,
  "pricePerPerson": 2500,
  "totalPrice": 12500,
  "status": "pending",
  "paymentStatus": "pending",
  "bookedAt": "2024-12-20T09:00:00Z",
  "specialRequests": "Vegetarian meal preference",
  "confirmationNumber": "VRN-TOUR-002-2024",
  "serviceProviderNotes": null
}
```

---

## 4. USER SUBCOLLECTIONS Setup

### Create Subcollection: `users/{userId}/service_bookings`

For each user, add their bookings as a subcollection:

```
Collection path: users/user_123/service_bookings
Document ID: booking_001

{
  "id": "booking_001",
  "serviceId": "guide_001",
  "serviceType": "guide",
  "guideName": "Rajesh Kumar",
  "bookingDate": "2024-12-25T10:00:00Z",
  "numberOfPeople": 1,
  "totalPrice": 1500,
  "status": "confirmed",
  "paymentStatus": "completed",
  "bookedAt": "2024-12-15T14:30:00Z",
  "confirmationNumber": "VRN-GUIDE-001-2024"
}
```

---

## 5. FIRESTORE SECURITY RULES

Add these security rules to protect your data:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Anyone can read guides and tours
    match /guides/{document=**} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    match /tours/{document=**} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    // Bookings - users can read their own, admins can create/update
    match /service_bookings/{document=**} {
      allow read: if request.auth != null && 
        (request.auth.token.admin == true || 
         resource.data.userId == request.auth.uid);
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
    
    // User subcollection bookings
    match /users/{userId}/service_bookings/{document=**} {
      allow read, write: if request.auth != null && 
        request.auth.uid == userId;
    }
  }
}
```

---

## 6. INDEXES (Optional but Recommended)

Create composite indexes for efficient querying:

### Index 1: Guides by Rating + Availability
```
Collection: guides
Fields:
  - isAvailable (Ascending)
  - rating (Descending)
  - createdAt (Descending)
```

### Index 2: Tours by Category + Price
```
Collection: tours
Fields:
  - category (Ascending)
  - pricePerPerson (Ascending)
  - rating (Descending)
```

### Index 3: Bookings by User + Date
```
Collection: service_bookings
Fields:
  - userId (Ascending)
  - bookingDate (Descending)
```

---

## 7. IMAGE URLS (Using Unsplash)

All sample images use Unsplash URLs. You can:
1. **Keep them as-is** (Unsplash allows free usage)
2. **Replace with your own images** (Upload to Firebase Storage)
3. **Use Firebase Storage paths** (gs://bucket/path/image.jpg)

To upload to Firebase Storage:
1. Go to Storage in Firebase Console
2. Create folders: `guides/` and `tours/`
3. Upload images
4. Get download URLs and update Firestore documents

---

## 8. VERIFICATION CHECKLIST

After setting up your database, verify:

- [ ] `guides` collection has 4 sample guides
- [ ] `tours` collection has 4 sample tours
- [ ] `service_bookings` collection has 2 sample bookings
- [ ] User subcollections exist for bookings
- [ ] All images load correctly in the app
- [ ] Filters work with sample data
- [ ] Search finds guides and tours
- [ ] Ratings display correctly
- [ ] Booking creation works
- [ ] No Firestore errors in console

---

## 9. QUICK COPY-PASTE DATA

### Guides Summary
| ID | Name | Specialty | Price/hr | Languages | Rating |
|----|------|-----------|----------|-----------|--------|
| guide_001 | Rajesh Kumar | Temple Rituals | 1500 | Hindi, English, Sanskrit | 4.8 |
| guide_002 | Priya Sharma | Yoga & Wellness | 1200 | Hindi, English, French | 4.9 |
| guide_003 | Vikram Singh | Adventure Trekking | 1800 | Hindi, English | 4.7 |
| guide_004 | Anjali Devi | Cultural Heritage | 1300 | Hindi, English, Bengali | 4.6 |

### Tours Summary
| ID | Title | Guide | Duration | Price/person | Category | Rating |
|----|-------|-------|----------|-------------|----------|--------|
| tour_001 | Heritage Tour | Rajesh | 6h | 2500 | Spiritual | 4.9 |
| tour_002 | Sunrise Yoga | Priya | 3h | 800 | Wellness | 4.8 |
| tour_003 | Jungle Trek | Vikram | 8h | 3500 | Adventure | 4.7 |
| tour_004 | Evening Culture | Anjali | 4h | 1800 | Cultural | 4.5 |

---

## 10. TESTING IN APP

Once data is in Firestore:

1. **Launch app** → Go to "Tours" tab
2. **Guides Tab**: Should see 4 guides loaded
3. **Tours Tab**: Should see 4 tours loaded
4. **Search**: Type "yoga" → Should find Priya's tour
5. **Filters**: Select "English" → Should filter results
6. **Click Guide**: Opens detail screen with full info
7. **Click Tour**: Opens detail with calendar picker
8. **Book**: Creates booking in Firestore

---

## 11. TROUBLESHOOTING

| Issue | Solution |
|-------|----------|
| No guides appear | Check: guides collection exists, data formatted correctly |
| Images not loading | Check: Image URLs are valid, CORS enabled for Unsplash |
| Filters not working | Check: selectedLanguages/Categories data types match |
| Booking fails | Check: User authenticated, Firestore rules allow write |
| No user bookings visible | Check: User subcollection created, booking userId matches |

---

## 12. NEXT STEPS

1. ✅ Set up all collections with sample data
2. ✅ Verify data displays in app
3. 🔄 Add more guides/tours as needed
4. 🔄 Collect real user bookings
5. 🔄 Implement booking management features
6. 🔄 Add advance payments integration

---

**Last Updated**: December 2024
**Database Version**: Phase 3.1
**Sample Data**: Ready for testing
**Status**: ✅ Complete
