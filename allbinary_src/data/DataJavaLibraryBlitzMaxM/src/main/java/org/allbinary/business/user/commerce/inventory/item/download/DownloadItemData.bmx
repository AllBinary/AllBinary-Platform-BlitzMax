' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item.download
' juses

Type DownloadItemData Extends JObject

    Method jinit_DownloadItemData:DownloadItemData()
        Return Self
    End Method
End Type

Type DownloadItemData_S
    Global jinst:DownloadItemData_S
    Field NAME:String
    Field ID:String
    Field SYSTEM:String
    Field PLATFORM:String
    Field SPECIAL_NAME:String
    Field VERSION:String
    Field CHANGES:String
    Field LICENSE_FILE:String
    Field FILE:String
    Field EXTRA_FILES:String
    Field SIZE:String
    Field VALID_TIME:String
    Field VALID_TIME_YEARS:String
    Field VALID_TIME_MONTHS:String
    Field VALID_TIME_DAYS:String
    Field VALID_TIME_HOURS:String
    Field VALID_TIME_MINUTES:String
    Field VALID_TIME_SECONDS:String
    Field RETRIES:String

    Function jc:DownloadItemData_S()
        If jinst = Null Then
            jinst = New DownloadItemData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "DOWNLOADITEM_NAME"
        Self.ID = "DOWNLOADITEM_ID"
        Self.SYSTEM = "DOWNLOADITEM_SYSTEM"
        Self.PLATFORM = "DOWNLOADITEM_PLATFORM"
        Self.SPECIAL_NAME = "DOWNLOADITEM_SPECIAL_NAME"
        Self.VERSION = "DOWNLOADITEM_VERSION"
        Self.CHANGES = "DOWNLOADITEM_CHANGES"
        Self.LICENSE_FILE = "DOWNLOADITEM_LICENSE_FILE"
        Self.FILE = "DOWNLOADITEM_FILE"
        Self.EXTRA_FILES = "DOWNLOADITEM_EXTRA_FILES"
        Self.SIZE = "DOWNLOADITEM_SIZE"
        Self.VALID_TIME = "DOWNLOADITEM_VALID_TIME"
        Self.VALID_TIME_YEARS = "DOWNLOADITEM_VALID_TIME_YEAR"
        Self.VALID_TIME_MONTHS = "DOWNLOADITEM_VALID_TIME_MONTH"
        Self.VALID_TIME_DAYS = "DOWNLOADITEM_VALID_TIME_DAY"
        Self.VALID_TIME_HOURS = "DOWNLOADITEM_VALID_TIME_HOUR"
        Self.VALID_TIME_MINUTES = "DOWNLOADITEM_VALID_TIME_MINUTES"
        Self.VALID_TIME_SECONDS = "DOWNLOADITEM_VALID_TIME_SECONDS"
        Self.RETRIES = "DOWNLOADITEM_RETRIES"
    End Method
End Type

