' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.image
' juses AdvertisementImageInterface TwoDimensionalConstraintInterface

Type AdvertisementImage Extends JObject Implements AdvertisementImageInterface
    Field imageFileName_AdvertisementImage:String
    Field imageUrl_AdvertisementImage:String
    Field constraint_AdvertisementImage:TwoDimensionalConstraintInterface
    

    Method jinit_AdvertisementImage:AdvertisementImage()
        Return Self
    End Method
    

    Method getFileName:String()
        Return Self.imageFileName_AdvertisementImage
    End Method
    

    Method getUrl:String()
        Return Self.imageUrl_AdvertisementImage
    End Method
    

    Method getTwoDimensionalConstraint:TwoDimensionalConstraintInterface()
        Return Self.constraint_AdvertisementImage
    End Method
End Type

Type AdvertisementImage_S
    Global jinst:AdvertisementImage_S

    Function jc:AdvertisementImage_S()
        If jinst = Null Then
            jinst = New AdvertisementImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

