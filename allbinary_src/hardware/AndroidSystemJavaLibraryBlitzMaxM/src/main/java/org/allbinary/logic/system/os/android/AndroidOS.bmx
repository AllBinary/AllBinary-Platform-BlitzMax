' Generated Code Do Not Modify
' package org.allbinary.logic.system.os.android
' juses GenericOperatingSystem StringMaker AndroidInfoFactory AndroidSystemProperties CommonSeps Exception

Type AndroidOS Extends GenericOperatingSystem
    Field stringBuffer_AndroidOS:StringMaker
    Field DEVICE_ID_AndroidOS:String
    Field DEVICE_SOFTWARE_VERSION_AndroidOS:String
    Field LINE_1_NUMBER_AndroidOS:String
    Field OUYA_AndroidOS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidOS()
        Self.stringBuffer_AndroidOS = New StringMaker.jinit_StringMaker()
        Self.DEVICE_ID_AndroidOS = "DeviceId"
        Self.DEVICE_SOFTWARE_VERSION_AndroidOS = "DeviceSoftwareVersion"
        Self.LINE_1_NUMBER_AndroidOS = "Line1Number"
        Self.OUYA_AndroidOS = "ouya"
    End Method
    

    Method jinit_AndroidOS:AndroidOS()
        Self.jinit_GenericOperatingSystem()
        Self.jfields_AndroidOS()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION > 10 Then
            Self.scalable = True
        End If
        Local properties:AndroidSystemProperties = AndroidSystemProperties_S.getInstance()
        Local commonStrings:CommonSeps = CommonSeps_S.getInstance()
        Self.stringBuffer_AndroidOS.append(Self.DEVICE_ID_AndroidOS)
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getDeviceId())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append(Self.DEVICE_SOFTWARE_VERSION_AndroidOS)
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getDeviceSoftwareVersion())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append(Self.LINE_1_NUMBER_AndroidOS)
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getLine1Number())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("NetworkCountryIso")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getNetworkCountryIso())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("NetworkOperator")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getNetworkOperator())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("NetworkOperatorName")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getNetworkOperatorName())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("NetworkType")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.appendint(properties.getNetworkType())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("PhoneType")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.appendint(properties.getPhoneType())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("SimCountryIso")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getSimCountryIso())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("SimOperator")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getSimOperator())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("SimOperatorName")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getSimOperatorName())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("SimSerialNumber")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getSimSerialNumber())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("SubscriberId")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getSubscriberId())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("VoiceMailAlphaTag")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getVoiceMailAlphaTag())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Self.stringBuffer_AndroidOS.append("VoiceMailNumber")
        Self.stringBuffer_AndroidOS.append(commonStrings.EQUALS)
        Self.stringBuffer_AndroidOS.append(properties.getVoiceMailNumber())
        Self.stringBuffer_AndroidOS.append(commonStrings.SPACE)
        Return Self
    End Method
    

    Method isOverScan:Int()
        Local properties:AndroidSystemProperties = AndroidSystemProperties_S.getInstance()
        If JR.indexOf((properties.getDevice()).ToLower(), Self.OUYA_AndroidOS) >= 0 Then
            Return True
        End If
        Return False
    End Method
    

    Method getOverScanXPercent:Int()
        Return 90
    End Method
    

    Method getOverScanYPercent:Int()
        Return 90
    End Method
    

    Method toString:String()
        Local osBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        osBuffer.append(Super.toString())
        osBuffer.append(CommonSeps_S.getInstance().SPACE)
        osBuffer.append("Other System Info: ~n")
        osBuffer.append(Self.stringBuffer_AndroidOS.toString())
        Return osBuffer.toString()
    End Method
End Type

Type AndroidOS_S
    Global jinst:AndroidOS_S

    Function jc:AndroidOS_S()
        If jinst = Null Then
            jinst = New AndroidOS_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

