' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.thumbnail
' juses AdvertisementThumbnailInterface TwoDimensionalConstraintInterface

Type AdvertisementThumbnail Extends JObject Implements AdvertisementThumbnailInterface
    Field imageFileName_AdvertisementThumbnail:String
    Field imageUrl_AdvertisementThumbnail:String
    Field constraint_AdvertisementThumbnail:TwoDimensionalConstraintInterface
    

    Method jinit_AdvertisementThumbnail:AdvertisementThumbnail()
        Return Self
    End Method
    

    Method getFileName:String()
        Return Self.imageFileName_AdvertisementThumbnail
    End Method
    

    Method getUrl:String()
        Return Self.imageUrl_AdvertisementThumbnail
    End Method
    

    Method getTwoDimensionalConstraint:TwoDimensionalConstraintInterface()
        Return Self.constraint_AdvertisementThumbnail
    End Method
End Type

Type AdvertisementThumbnail_S
    Global jinst:AdvertisementThumbnail_S

    Function jc:AdvertisementThumbnail_S()
        If jinst = Null Then
            jinst = New AdvertisementThumbnail_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

