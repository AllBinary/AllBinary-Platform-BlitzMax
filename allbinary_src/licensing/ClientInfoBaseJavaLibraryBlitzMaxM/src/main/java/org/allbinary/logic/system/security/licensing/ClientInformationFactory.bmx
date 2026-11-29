' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LogUtil CommonStrings StringUtil ClientInformation

Type ClientInformationFactory Extends JObject

    Method jinit_ClientInformationFactory:ClientInformationFactory()
        Return Self
    End Method
    

    Method getInstance:ClientInformation()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        logUtil_l.putF(commonStrings_l.NOT_IMPLEMENTED, Self, commonStrings_l.GET_INSTANCE)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Return New ClientInformation.jinit_ClientInformation(stringUtil_l.NULL_STRING, stringUtil_l.NULL_STRING, stringUtil_l.NULL_STRING, stringUtil_l.NULL_STRING)
    End Method
End Type

Type ClientInformationFactory_S
    Global jinst:ClientInformationFactory_S

    Function jc:ClientInformationFactory_S()
        If jinst = Null Then
            jinst = New ClientInformationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

