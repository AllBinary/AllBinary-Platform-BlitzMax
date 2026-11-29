' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.quoterequest
' juses LogUtil QuoteRequestEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type QuoteRequestEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_QuoteRequestEntityFactory:QuoteRequestEntityFactory()
        Self.jfields_QuoteRequestEntityFactory()
        Return Self
    End Method
    

    Method getQuoteRequestEntityInstance:QuoteRequestEntity()
        Try
            Return New QuoteRequestEntity.jinit_QuoteRequestEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type QuoteRequestEntityFactory_S
    Global jinst:QuoteRequestEntityFactory_S
    Field instance:QuoteRequestEntityFactory

    Function jc:QuoteRequestEntityFactory_S()
        If jinst = Null Then
            jinst = New QuoteRequestEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New QuoteRequestEntityFactory.jinit_QuoteRequestEntityFactory()
    End Method
    

    Function getInstance:QuoteRequestEntityFactory()
        Return QuoteRequestEntityFactory_S.jc().instance
    End Function
End Type

