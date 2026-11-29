' Generated Code Do Not Modify
' package org.allbinary.business.advertisement
' juses

Type AdvertisementProcessorInterface Extends JObject

    Method jinit_AdvertisementProcessorInterface:AdvertisementProcessorInterface()
        Return Self
    End Method
    

    Method process()
    End Method
    

    Method start()
    End Method
    

    Method stop()
    End Method
End Type

Type AdvertisementProcessorInterface_S
    Global jinst:AdvertisementProcessorInterface_S

    Function jc:AdvertisementProcessorInterface_S()
        If jinst = Null Then
            jinst = New AdvertisementProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

