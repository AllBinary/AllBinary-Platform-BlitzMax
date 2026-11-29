' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.android
' juses ResourceUtil CommonStrings Context StringUtil Build

Type AndroidSystemProperties Extends JObject
    Field commonStrings_AndroidSystemProperties_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidSystemProperties()
        Self.commonStrings_AndroidSystemProperties_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AndroidSystemProperties:AndroidSystemProperties(context_l:Context)
        Self.jfields_AndroidSystemProperties()
        Return Self
    End Method
    

    Method getDeviceId:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getDeviceSoftwareVersion:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getLine1Number:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getNetworkCountryIso:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getNetworkOperator:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getNetworkOperatorName:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getSimCountryIso:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getSimOperator:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getSimOperatorName:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getSimSerialNumber:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getSubscriberId:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getVoiceMailAlphaTag:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getVoiceMailNumber:String()
        Return Self.commonStrings_AndroidSystemProperties_t.DISABLE
    End Method
    

    Method getNetworkType:Int()
        Return -1
    End Method
    

    Method getPhoneType:Int()
        Return -1
    End Method
    

    Method getBoard:String()
        Return Build_S.jc().BOARD
    End Method
    

    Method getBrand:String()
        Return Build_S.jc().BRAND
    End Method
    

    Method getDevice:String()
        Return Build_S.jc().DEVICE
    End Method
    

    Method getFingerprint:String()
        Return Build_S.jc().FINGERPRINT
    End Method
    

    Method getHost:String()
        Return Build_S.jc().HOST
    End Method
    

    Method getId:String()
        Return Build_S.jc().ID
    End Method
    

    Method getModel:String()
        Return Build_S.jc().MODEL
    End Method
    

    Method getProduct:String()
        Return Build_S.jc().PRODUCT
    End Method
    

    Method getTags:String()
        Return Build_S.jc().TAGS
    End Method
    

    Method getTime:Long()
        Return Build_S.jc().TIME
    End Method
    

    Method getType:String()
        Return Build_S.jc().TYPE_
    End Method
    

    Method getUser:String()
        Return Build_S.jc().USER
    End Method
End Type

Type AndroidSystemProperties_S
    Global jinst:AndroidSystemProperties_S
    Field SINGLETON:AndroidSystemProperties

    Function jc:AndroidSystemProperties_S()
        If jinst = Null Then
            jinst = New AndroidSystemProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New AndroidSystemProperties.jinit_AndroidSystemProperties(ResourceUtil_S.getInstance().getContext())
    End Method
    

    Function getInstance:AndroidSystemProperties()
        Return AndroidSystemProperties_S.jc().SINGLETON
    End Function
End Type

