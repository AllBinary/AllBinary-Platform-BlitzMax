' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses Money DisplayInBrowserContraintsInterface

Interface AdvertisementInterface
    Method getArtist:String()
    Method getArtistLink:String()
    Method getTitle:String()
    Method getDateAdded:String()
    Method getDirectory:String()
    Method getFramedLink:String()
    Method getListPrice:Money()
    Method getOurPrice:Money()
    Method getRank:Int()
    Method getImage:AdvertisementImageInterface()
    Method getProduct:AdvertisementProductInterface()
    Method getThumbnail:AdvertisementThumbnailInterface()
    Method getDisplayInBrowserContraintsInterface:DisplayInBrowserContraintsInterface()
    Method setArtist(artist:String)
    Method setArtistLink(artistLink:String)
    Method setTitle(title:String)
    Method setDateAdded(dateAdded:String)
    Method setDirectory(directory:String)
    Method setFramedLink(framedLink:String)
    Method setRank(rank:Int)
    Method setImage(AdvertisementImageInterface_l:AdvertisementImageInterface)
    Method setProduct(AdvertisementProductInterface_l:AdvertisementProductInterface)
    Method setThumbnail(AdvertisementThumbnailInterface_l:AdvertisementThumbnailInterface)
End Interface

Type AdvertisementInterface_S
    Global jinst:AdvertisementInterface_S

    Function jc:AdvertisementInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

