' Generated Code Do Not Modify
' package admin.tags
' juses TableTag AdminConfigurationHelperFactory AdminConfigurationRequestHelperFactory

Type AdminConfigurationTag Extends TableTag
    

    Method jinit_AdminConfigurationTag:AdminConfigurationTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New AdminConfigurationHelperFactory.jinit_AdminConfigurationHelperFactory())
        Self.setTagRequestHelperFactory(New AdminConfigurationRequestHelperFactory.jinit_AdminConfigurationRequestHelperFactory())
        Return Self
    End Method
End Type

Type AdminConfigurationTag_S
    Global jinst:AdminConfigurationTag_S

    Function jc:AdminConfigurationTag_S()
        If jinst = Null Then
            jinst = New AdminConfigurationTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

