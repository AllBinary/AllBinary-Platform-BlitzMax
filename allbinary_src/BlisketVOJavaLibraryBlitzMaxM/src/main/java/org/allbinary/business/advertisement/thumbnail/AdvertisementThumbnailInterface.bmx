' Generated Code Do Not Modify
' package org.allbinary.business.advertisement.thumbnail
' juses AdvertisementImageInterface

Interface AdvertisementThumbnailInterface Extends AdvertisementImageInterface
End Interface

Type AdvertisementThumbnailInterface_S
    Global jinst:AdvertisementThumbnailInterface_S

    Function jc:AdvertisementThumbnailInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementThumbnailInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

