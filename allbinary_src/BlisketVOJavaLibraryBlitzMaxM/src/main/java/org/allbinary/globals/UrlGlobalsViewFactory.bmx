' Generated Code Do Not Modify
' package org.allbinary.globals
' juses LogUtil UrlGlobalsView DomNodeInterface CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type UrlGlobalsViewFactory Extends JObject
    

    Method jinit_UrlGlobalsViewFactory:UrlGlobalsViewFactory()
        Return Self
    End Method
End Type

Type UrlGlobalsViewFactory_S
    Global jinst:UrlGlobalsViewFactory_S

    Function jc:UrlGlobalsViewFactory_S()
        If jinst = Null Then
            jinst = New UrlGlobalsViewFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DomNodeInterface()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return DomNodeInterface(New UrlGlobalsView.jinit_UrlGlobalsView())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "GlobalsViewFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

