import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../widgets/custom_app_bar.dart';

class LegalGenericPage extends StatelessWidget {
  final String title;
  final String? lastUpdated;
  final List<Widget> children;

  const LegalGenericPage({
    super.key,
    required this.title,
    this.lastUpdated,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: title),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (lastUpdated != null)
              Padding(
                padding: EdgeInsets.only(bottom: 2.h),
                child: Text(
                  'Effective Date: $lastUpdated',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontStyle: FontStyle.italic,
                      ),
                ),
              ),
            ...children,
            SizedBox(height: 5.h),
          ],
        ),
      ),
    );
  }
}

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LegalGenericPage(
      title: 'Privacy Policy',
      lastUpdated: 'December 23, 2025',
      children: [
        _buildSection(context, 'Overview',
            'At Drepto Biodevices Pvt. Ltd., located at SINE, Rahul Bajaj Building, IIT Bombay, Powai, Mumbai, we are committed to protecting your privacy. This policy outlines how we collect, use, and safeguard your information when you order products like the Drepto Shanti Pain Patch or Suraveda Relief.'),
        _buildSection(
            context,
            'Information We Collect',
            '• Personal Information: Name, shipping address, email address, and phone number required to process your orders.\n\n'
                '• Health Information: We do strictly not store sensitive medical records. However, if you voluntarily provide feedback regarding your experience with our pain relief products, this data may be anonymized and used for research purposes.'),
        _buildSection(
            context,
            'How We Use Your Information',
            '• To fulfill orders and deliver products to your doorstep.\n'
                '• To send order confirmations and shipping updates.\n'
                '• To improve our website functionality and customer service.\n'
                '• To comply with legal obligations.'),
        _buildSection(context, 'Data Security',
            'We implement industry-standard security measures to protect your personal data during transmission and storage. Payment processing is handled by secure third-party gateways; we do not store your credit/debit card details on our servers.'),
        _buildSection(context, 'Third-Party Disclosure',
            'We do not sell, trade, or transfer your personally identifiable information to outside parties, except for trusted third parties who assist us in operating our website and conducting our business (e.g., logistics partners), so long as those parties agree to keep this information confidential.'),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 1.h),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LegalGenericPage(
      title: 'Terms of Service',
      lastUpdated: 'December 23, 2025',
      children: [
        _buildSection(context, 'Introduction',
            'Welcome to Drepto Biodevices Pvt. Ltd. ("Company", "we", "our", "us"). These Terms and Conditions govern your use of our application and the purchase of our products. By accessing our app and purchasing our products, you agree to be bound by these terms.'),
        _buildSection(
            context,
            'Medical Disclaimer',
            'While our products are developed based on research by IIT Bombay and are designed to provide relief from pain and inflammation, the content on our app is for informational purposes only.\n\n'
                '• Consultation: Our products are not a substitute for professional medical advice, diagnosis, or treatment. Always seek the advice of your physician regarding any medical condition.\n'
                '• Usage: Products must be used strictly as directed for external use only via transdermal delivery.\n'
                '• Sensitivities: Users with specific allergies to herbal ingredients like Menthol, Camphor, Eucalyptus Oil, or Methyl Salicylate should exercise caution.'),
        _buildSection(context, 'Product Information',
            'We strive to ensure that product descriptions are accurate. However, we do not warrant that product descriptions or other content are error-free.'),
        _buildSection(context, 'Intellectual Property',
            'All content, trademarks, and data on this site, including the "Drepto" brand and references to our incubation/association with SINE, IIT Bombay, are the property of Drepto Biodevices Pvt. Ltd.'),
        _buildSection(context, 'Governing Law',
            'These terms shall be governed by the laws of India. Any disputes shall be subject to the exclusive jurisdiction of the courts located in Mumbai, Maharashtra.'),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 1.h),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class RefundPolicyPage extends StatelessWidget {
  const RefundPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LegalGenericPage(
      title: 'Refund Policy',
      children: [
        _buildSection(context, 'Overview',
            'At Drepto Biodevices, we take pride in our rigorous quality standards. Due to the nature of our products—hygienic, transdermal patches for external use—our return policy is structured to ensure the safety of all customers.'),
        _buildSection(
            context,
            'Non-Returnable Items',
            'Due to health and hygiene regulations, we cannot accept returns on opened or used products. This applies to:\n'
                '• Opened pouches of Drepto Suraveda Relief, MenstroHerb Sheet, or Shanti Pain Patch.\n'
                '• Patches where the liners have been peeled off.'),
        _buildSection(
            context,
            'Eligibility for Refunds/Replacements',
            'You are eligible for a full refund or free replacement strictly under the following circumstances:\n'
                '• Defective Product: The product received is damaged.\n'
                '• Wrong Item: You received a product different from what you ordered.\n'
                '• Expiry: The product delivered is past its expiration date.'),
        _buildSection(
            context,
            'How to Initiate a Return',
            '• Notification: You must notify us within 48 hours of delivery by emailing support@dreptobiodevices.com with your Order ID and clear photographs.\n'
                '• Verification: Our team will review the claim.\n'
                '• Refund Processing: Refunds will be processed to the original payment method within 7-10 business days after claim approval.'),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 1.h),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class ShippingPolicyPage extends StatelessWidget {
  const ShippingPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LegalGenericPage(
      title: 'Shipping Policy',
      children: [
        _buildSection(context, 'Shipping Destinations',
            'We currently ship to all major cities and pin codes across India. Orders are dispatched from our fulfillment centers or our headquarters in Mumbai.'),
        _buildSection(
            context,
            'Processing Time',
            '• Orders are typically processed within 24-48 hours of payment confirmation.\n'
                '• Orders placed on weekends or public holidays will be processed on the next business day.'),
        _buildSection(
            context,
            'Delivery Timelines',
            '• Mumbai / Maharashtra: 2-3 Business Days\n'
                '• Metro Cities: 3-5 Business Days\n'
                '• Rest of India: 5-7 Business Days\n\n'
                'Note: Delivery times are estimates and may vary due to external factors.'),
        _buildSection(context, 'Shipping Charges',
            'Standard shipping charges apply. We offer free shipping on orders above ₹499.'),
        _buildSection(context, 'Tracking Your Order',
            'Once your order is dispatched, you will receive a tracking link via email/SMS.'),
        _buildSection(context, 'Damaged Packages',
            'If the outer packaging appears tampered with or heavily damaged at the time of delivery, please do not accept the package. Refuse delivery and contact our support team immediately.'),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          SizedBox(height: 1.h),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
