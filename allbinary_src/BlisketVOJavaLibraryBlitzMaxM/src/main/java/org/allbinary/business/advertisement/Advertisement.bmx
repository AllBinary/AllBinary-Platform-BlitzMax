' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses AdvertisementInterface Money AdvertisementImageInterface AdvertisementProductInterface AdvertisementThumbnailInterface DisplayInBrowserContraintsInterface

Type Advertisement Extends JObject Implements AdvertisementInterface
    Field artist_Advertisement:String
    Field artistLink_Advertisement:String
    Field title_Advertisement:String
    Field dateAdded_Advertisement:String
    Field directory_Advertisement:String
    Field framedLink_Advertisement:String
    Field rank_Advertisement:Int
    Field listPrice_Advertisement:Money
    Field ourPrice_Advertisement:Money
    Field image_Advertisement:AdvertisementImageInterface
    Field product_Advertisement:AdvertisementProductInterface
    Field thumbnail_Advertisement:AdvertisementThumbnailInterface
    Field displayInBrowserContraintsInterface_Advertisement_t:DisplayInBrowserContraintsInterface
    

    Method jinit_Advertisement:Advertisement()
        Self.displayInBrowserContraintsInterface_Advertisement_t = Null
        Return Self
    End Method
    

    Method getArtist:String()
        Return Self.artist_Advertisement
    End Method
    

    Method setArtist(artist:String)
        Self.artist_Advertisement = artist
    End Method
    

    Method getArtistLink:String()
        Return Self.artistLink_Advertisement
    End Method
    

    Method setArtistLink(artistLink:String)
        Self.artistLink_Advertisement = artistLink
    End Method
    

    Method getTitle:String()
        Return Self.title_Advertisement
    End Method
    

    Method setTitle(title:String)
        Self.title_Advertisement = title
    End Method
    

    Method getDateAdded:String()
        Return Self.dateAdded_Advertisement
    End Method
    

    Method setDateAdded(dateAdded:String)
        Self.dateAdded_Advertisement = dateAdded
    End Method
    

    Method getDirectory:String()
        Return Self.directory_Advertisement
    End Method
    

    Method setDirectory(directory:String)
        Self.directory_Advertisement = directory
    End Method
    

    Method getFramedLink:String()
        Return Self.framedLink_Advertisement
    End Method
    

    Method setFramedLink(framedLink:String)
        Self.framedLink_Advertisement = framedLink
    End Method
    

    Method getListPrice:Money()
        Return Self.listPrice_Advertisement
    End Method
    

    Method setListPrice(listPrice:Money)
        Self.listPrice_Advertisement = listPrice
    End Method
    

    Method getOurPrice:Money()
        Return Self.ourPrice_Advertisement
    End Method
    

    Method setOurPrice(ourPrice:Money)
        Self.ourPrice_Advertisement = ourPrice
    End Method
    

    Method getRank:Int()
        Return Self.rank_Advertisement
    End Method
    

    Method setRank(rank:Int)
        Self.rank_Advertisement = rank
    End Method
    

    Method getImage:AdvertisementImageInterface()
        Return Self.image_Advertisement
    End Method
    

    Method setImage(image:AdvertisementImageInterface)
        Self.image_Advertisement = image
    End Method
    

    Method getProduct:AdvertisementProductInterface()
        Return Self.product_Advertisement
    End Method
    

    Method setProduct(product:AdvertisementProductInterface)
        Self.product_Advertisement = product
    End Method
    

    Method getThumbnail:AdvertisementThumbnailInterface()
        Return Self.thumbnail_Advertisement
    End Method
    

    Method setThumbnail(thumbnail:AdvertisementThumbnailInterface)
        Self.thumbnail_Advertisement = thumbnail
    End Method
    

    Method getDisplayInBrowserContraintsInterface:DisplayInBrowserContraintsInterface()
        Return Self.displayInBrowserContraintsInterface_Advertisement_t
    End Method
End Type

Type Advertisement_S
    Global jinst:Advertisement_S

    Function jc:Advertisement_S()
        If jinst = Null Then
            jinst = New Advertisement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

