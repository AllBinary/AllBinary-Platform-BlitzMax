' Generated Code Do Not Modify
' package org.allbinary.persistance
' juses StringMaker CommonSeps AbeClientInformationInterface

Type PlatformRecordIdUtil Extends JObject
    Field PLATFORM_SHORT_NAME_PlatformRecordIdUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlatformRecordIdUtil()
        Self.PLATFORM_SHORT_NAME_PlatformRecordIdUtil = "HTML"
    End Method

    Method jinit_PlatformRecordIdUtil:PlatformRecordIdUtil()
        Self.jfields_PlatformRecordIdUtil()
        Return Self
    End Method
    

    Method getRecordId:String(abeClientInformation:AbeClientInformationInterface, baseRecordId:String)
        Return New StringMaker.jinit_StringMaker().append(abeClientInformation.toShortString()).append(CommonSeps_S.getInstance().UNDERSCORE).append(Self.PLATFORM_SHORT_NAME_PlatformRecordIdUtil).append(baseRecordId).toString()
    End Method
End Type

Type PlatformRecordIdUtil_S
    Global jinst:PlatformRecordIdUtil_S
    Field instance:PlatformRecordIdUtil

    Function jc:PlatformRecordIdUtil_S()
        If jinst = Null Then
            jinst = New PlatformRecordIdUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PlatformRecordIdUtil.jinit_PlatformRecordIdUtil()
    End Method
    

    Function getInstance:PlatformRecordIdUtil()
        Return PlatformRecordIdUtil_S.jc().instance
    End Function
End Type

