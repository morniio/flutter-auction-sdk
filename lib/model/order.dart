
import 'package:morni_auction/model/vehicle.dart';

import 'featuredImage.dart';

class Order {
  Order({
    required this.id,
    required this.sellerOrderInitiateId,
    required this.vehicleId,
    required this.statusId,
    required this.changeRequestReason,
    required this.deliveryTypeId,
    required this.entityId,
    required this.buyNowEnabled,
    required this.buyNowPrice,
    required this.accidentSurveyorId,
    required this.accidentReportNumber,
    required this.marketValue,
    required this.currentValue,
    required this.saleValue,
    required this.sumInsured,
    required this.damageReportMediaId,
    required this.videoLinkMediaId,
    required this.vehicleWithdrawalLetterMediaId,
    required this.vehicleWaiverLetterMediaId,
    required this.orgVehicleWaiverLetterMediaId,
    required this.vehicleRegistrationMediaId,
    required this.featuredImageId,
    required this.brief,
    required this.nationalMediaId,
    required this.yardId,
    required this.branchId,
    required this.expectedArrivalDate,
    required this.suggestedAuctionDate,
    required this.auctionStartDate,
    required this.pickupDate,
    required this.pickupAddress,
    required this.contactPhone,
    required this.ownerPhone,
    required this.approvedDate,
    required this.relistedAuctionCount,
    required this.tourLink,
    required this.salesReadinessDate,
    required this.entityPickupLocationId,
    required this.registrationType,
    required this.mvpiImageId,
    required this.mvpiEndDate,
    required this.sellerTypeId,
    required this.plateTypeDesc,
    required this.ownerName,
    required this.fetchedFromElm,
    required this.mojazReportUrl,
    required this.retrieveMojazReport,
    required this.mojazReportFileName,
    required this.iban,
    required this.mvpiStatus,
    required this.hasMissingDocuments,
    required this.autoApproveForAuction,
    required this.ignoreOwnershipTransferIssue,
    required this.createdAt,
    required this.note,
    required this.vehicle,
    required this.featuredImage,
  });

  final int? id;
  final dynamic sellerOrderInitiateId;
  final int? vehicleId;
  final int? statusId;
  final dynamic changeRequestReason;
  final int? deliveryTypeId;
  final int? entityId;
  final int? buyNowEnabled;
  final int? buyNowPrice;
  final dynamic accidentSurveyorId;
  final dynamic accidentReportNumber;
  final dynamic marketValue;
  final dynamic currentValue;
  final dynamic saleValue;
  final dynamic sumInsured;
  final dynamic damageReportMediaId;
  final dynamic videoLinkMediaId;
  final dynamic vehicleWithdrawalLetterMediaId;
  final int? vehicleWaiverLetterMediaId;
  final dynamic orgVehicleWaiverLetterMediaId;
  final int? vehicleRegistrationMediaId;
  final int? featuredImageId;
  final String? brief;
  final dynamic nationalMediaId;
  final dynamic yardId;
  final dynamic branchId;
  final dynamic expectedArrivalDate;
  final dynamic suggestedAuctionDate;
  final dynamic auctionStartDate;
  final dynamic pickupDate;
  final dynamic pickupAddress;
  final dynamic contactPhone;
  final dynamic ownerPhone;
  final DateTime? approvedDate;
  final int? relistedAuctionCount;
  final dynamic tourLink;
  final dynamic salesReadinessDate;
  final dynamic entityPickupLocationId;
  final String? registrationType;
  final int? mvpiImageId;
  final DateTime? mvpiEndDate;
  final dynamic sellerTypeId;
  final dynamic plateTypeDesc;
  final String? ownerName;
  final int? fetchedFromElm;
  final dynamic mojazReportUrl;
  final int? retrieveMojazReport;
  final dynamic mojazReportFileName;
  final dynamic iban;
  final int? mvpiStatus;
  final dynamic hasMissingDocuments;
  final int? autoApproveForAuction;
  final int? ignoreOwnershipTransferIssue;
  final DateTime? createdAt;
  final dynamic note;
  final Vehicle? vehicle;
  final FeaturedImage? featuredImage;

  factory Order.fromJson(Map<String, dynamic> json){
    return Order(
      id: json["id"],
      sellerOrderInitiateId: json["seller_order_initiate_id"],
      vehicleId: json["vehicle_id"],
      statusId: json["status_id"],
      changeRequestReason: json["change_request_reason"],
      deliveryTypeId: json["delivery_type_id"],
      entityId: json["entity_id"],
      buyNowEnabled: json["buy_now_enabled"],
      buyNowPrice: json["buy_now_price"],
      accidentSurveyorId: json["accident_surveyor_id"],
      accidentReportNumber: json["accident_report_number"],
      marketValue: json["market_value"],
      currentValue: json["current_value"],
      saleValue: json["sale_value"],
      sumInsured: json["sum_insured"],
      damageReportMediaId: json["damage_report_media_id"],
      videoLinkMediaId: json["video_link_media_id"],
      vehicleWithdrawalLetterMediaId: json["vehicle_withdrawal_letter_media_id"],
      vehicleWaiverLetterMediaId: json["vehicle_waiver_letter_media_id"],
      orgVehicleWaiverLetterMediaId: json["org_vehicle_waiver_letter_media_id"],
      vehicleRegistrationMediaId: json["vehicle_registration_media_id"],
      featuredImageId: json["featured_image_id"],
      brief: json["brief"],
      nationalMediaId: json["national_media_id"],
      yardId: json["yard_id"],
      branchId: json["branch_id"],
      expectedArrivalDate: json["expected_arrival_date"],
      suggestedAuctionDate: json["suggested_auction_date"],
      auctionStartDate: json["auction_start_date"],
      pickupDate: json["pickup_date"],
      pickupAddress: json["pickup_address"],
      contactPhone: json["contact_phone"],
      ownerPhone: json["owner_phone"],
      approvedDate: DateTime.tryParse(json["approved_date"] ?? ""),
      relistedAuctionCount: json["relisted_auction_count"],
      tourLink: json["tour_link"],
      salesReadinessDate: json["sales_readiness_date"],
      entityPickupLocationId: json["entity_pickup_location_id"],
      registrationType: json["registration_type"],
      mvpiImageId: json["mvpi_image_id"],
      mvpiEndDate: DateTime.tryParse(json["mvpi_end_date"] ?? ""),
      sellerTypeId: json["seller_type_id"],
      plateTypeDesc: json["plate_type_desc"],
      ownerName: json["owner_name"],
      fetchedFromElm: json["fetched_from_elm"],
      mojazReportUrl: json["mojaz_report_url"],
      retrieveMojazReport: json["retrieve_mojaz_report"],
      mojazReportFileName: json["mojaz_report_file_name"],
      iban: json["iban"],
      mvpiStatus: json["mvpi_status"],
      hasMissingDocuments: json["has_missing_documents"],
      autoApproveForAuction: json["auto_approve_for_auction"],
      ignoreOwnershipTransferIssue: json["ignore_ownership_transfer_issue"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      note: json["note"],
      vehicle: json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
      featuredImage: json["featuredImage"] == null ? null : FeaturedImage.fromJson(json["featuredImage"]),
    );
  }

}