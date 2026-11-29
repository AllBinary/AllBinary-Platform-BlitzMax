' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses LogUtil CategoryLoader CommonStrings LogConfigTypes LogConfigTypeFactory Exception CategoryLoaderInterface CategoryFactoryInterface

Type CategoryLoaderFactory Extends JObject
    

    Method jinit_CategoryLoaderFactory:CategoryLoaderFactory()
        Return Self
    End Method
End Type

Type CategoryLoaderFactory_S
    Global jinst:CategoryLoaderFactory_S

    Function jc:CategoryLoaderFactory_S()
        If jinst = Null Then
            jinst = New CategoryLoaderFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:CategoryLoaderInterface(categoryFactoryInterface_l:CategoryFactoryInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New CategoryLoader.jinit_CategoryLoader(categoryFactoryInterface_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "CategoryNodeFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

