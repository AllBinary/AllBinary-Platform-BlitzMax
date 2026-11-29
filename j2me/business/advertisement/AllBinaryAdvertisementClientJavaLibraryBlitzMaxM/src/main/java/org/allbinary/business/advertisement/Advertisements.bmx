' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses BasicArrayListD BasicArrayList AdvertisementProcessorInterface MyRandomFactory LockedUtil

Type Advertisements Extends JObject
    Field bannerList_Advertisements:BasicArrayList
    Field pageList_Advertisements:BasicArrayList
    Field myRandomFactory_Advertisements_t:MyRandomFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Advertisements()
        Self.bannerList_Advertisements = New BasicArrayListD.jinit_BasicArrayListD()
        Self.pageList_Advertisements = New BasicArrayListD.jinit_BasicArrayListD()
        Self.myRandomFactory_Advertisements_t = MyRandomFactory_S.getInstance()
    End Method

    Method jinit_Advertisements:Advertisements()
        Self.jfields_Advertisements()
        Return Self
    End Method
    

    Method addPage(advertisementProcessorInterface_l:AdvertisementProcessorInterface)
        If (Not Self.pageList_Advertisements.contains(advertisementProcessorInterface_l)) Then
            Self.pageList_Advertisements.add(advertisementProcessorInterface_l)
        End If
    End Method
    

    Method startRandomPage()
        Local size:Int = Self.pageList_Advertisements.size()
        If size > 0 Then
            Local random:Int = Self.myRandomFactory_Advertisements_t.getAbsoluteNextInt(size)
            Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.pageList_Advertisements.objectArray[random])
            advertisementProcessorInterface_l.start()
        End If
    End Method
    

    Method processRandomPage()
        If LockedUtil_S.getInstance().isLocked() Then
            Local size:Int = Self.pageList_Advertisements.size()
            If size > 0 Then
                Local random:Int = Self.myRandomFactory_Advertisements_t.getAbsoluteNextInt(size)
                Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.pageList_Advertisements.objectArray[random])
                advertisementProcessorInterface_l.process()
            End If
        End If
    End Method
    

    Method stopAllPage()
        If 1 Then
            Local index:Int = Self.pageList_Advertisements.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.pageList_Advertisements.objectArray[index])
            advertisementProcessorInterface_l.stop()
            Wend
        End If
    End Method
    

    Method addBanner(advertisementProcessorInterface_l:AdvertisementProcessorInterface)
        If (Not Self.bannerList_Advertisements.contains(advertisementProcessorInterface_l)) Then
            Self.bannerList_Advertisements.add(advertisementProcessorInterface_l)
        End If
    End Method
    

    Method startAll()
        If 1 Then
            Local index:Int = Self.bannerList_Advertisements.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.bannerList_Advertisements.objectArray[index])
            advertisementProcessorInterface_l.start()
            Wend
        End If
    End Method
    

    Method stopAllBanner()
        If 1 Then
            Local index:Int = Self.bannerList_Advertisements.size()
            #jl3
            While JR.preAddI(index, -1) >= 0
            Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.bannerList_Advertisements.objectArray[index])
            advertisementProcessorInterface_l.stop()
            Wend
        End If
    End Method
    

    Method getBanner:AdvertisementProcessorInterface(index:Int)
        Local advertisementProcessorInterface_l:AdvertisementProcessorInterface = AdvertisementProcessorInterface(Self.bannerList_Advertisements.objectArray[index])
        Return advertisementProcessorInterface_l
    End Method
    

    Method stopAll()
        Self.stopAllBanner()
        Self.stopAllPage()
    End Method
End Type

Type Advertisements_S
    Global jinst:Advertisements_S

    Function jc:Advertisements_S()
        If jinst = Null Then
            jinst = New Advertisements_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

