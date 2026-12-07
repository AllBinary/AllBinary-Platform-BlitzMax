' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root.store.theme
' juses CategoryPropertiesFactoryInterface LogUtil CategoryPropertiesInterface RootStoreThemeCategoryProperties TransformInfoInterface Exception AbPath Node HashMap CommonStrings LogConfigTypes LogConfigTypeFactory

Type RootStoreThemeCategoryPropertiesFactory Extends JObject Implements CategoryPropertiesFactoryInterface
    Field logUtil_t:LogUtil
    Field categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t:CategoryPropertiesInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RootStoreThemeCategoryPropertiesFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RootStoreThemeCategoryPropertiesFactory:RootStoreThemeCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_RootStoreThemeCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t = jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreThemeCategoryProperties.jinit_RootStoreThemeCategoryProperties(transformInfoInterface_l))
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryPropertiesFactory:RootStoreThemeCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, abPath_l:AbPath)
        Self.jfields_RootStoreThemeCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t = jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreThemeCategoryProperties.jinit_RootStoreThemeCategoryProperties(transformInfoInterface_l, abPath_l))
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryPropertiesFactory:RootStoreThemeCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, node_l:Node)
        Self.jfields_RootStoreThemeCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t = jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreThemeCategoryProperties.jinit_RootStoreThemeCategoryProperties(transformInfoInterface_l, node_l))
        Return Self
    End Method
    

    Method jinit_RootStoreThemeCategoryPropertiesFactory:RootStoreThemeCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, categoryPropertiesHashMap:HashMap)
        Self.jfields_RootStoreThemeCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t = jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreThemeCategoryProperties.jinit_RootStoreThemeCategoryProperties(transformInfoInterface_l, categoryPropertiesHashMap))
        Return Self
    End Method
    

    Method getInstance:CategoryPropertiesInterface()
        Try
            Return jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface(Self.categoryPropertiesInterface_RootStoreThemeCategoryPropertiesFactory_t)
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

Type RootStoreThemeCategoryPropertiesFactory_S
    Global jinst:RootStoreThemeCategoryPropertiesFactory_S

    Function jc:RootStoreThemeCategoryPropertiesFactory_S()
        If jinst = Null Then
            jinst = New RootStoreThemeCategoryPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_RootStoreThemeCategoryPropertiesFactory_categorypropertiesinterface:CategoryPropertiesInterface(o:Object)
    Return CategoryPropertiesInterface(o)
End Function

