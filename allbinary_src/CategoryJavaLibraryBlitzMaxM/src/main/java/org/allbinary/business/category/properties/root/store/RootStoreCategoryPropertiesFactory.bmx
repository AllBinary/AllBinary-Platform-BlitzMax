' Generated Code Do Not Modify
' package org.allbinary.business.category.properties.root.store
' juses CategoryPropertiesFactoryInterface LogUtil CategoryPropertiesInterface RootStoreCategoryProperties TransformInfoInterface Exception AbPath Node HashMap CommonStrings LogConfigTypes LogConfigTypeFactory

Type RootStoreCategoryPropertiesFactory Extends JObject Implements CategoryPropertiesFactoryInterface
    Field logUtil_t:LogUtil
    Field categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t:CategoryPropertiesInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RootStoreCategoryPropertiesFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RootStoreCategoryPropertiesFactory:RootStoreCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_RootStoreCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t = jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreCategoryProperties.jinit_RootStoreCategoryProperties(transformInfoInterface_l))
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryPropertiesFactory:RootStoreCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, abPath_l:AbPath)
        Self.jfields_RootStoreCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t = jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreCategoryProperties.jinit_RootStoreCategoryProperties(transformInfoInterface_l, abPath_l))
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryPropertiesFactory:RootStoreCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, node_l:Node)
        Self.jfields_RootStoreCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t = jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreCategoryProperties.jinit_RootStoreCategoryProperties(transformInfoInterface_l, node_l))
        Return Self
    End Method
    

    Method jinit_RootStoreCategoryPropertiesFactory:RootStoreCategoryPropertiesFactory(transformInfoInterface_l:TransformInfoInterface, categoryPropertiesHashMap:HashMap)
        Self.jfields_RootStoreCategoryPropertiesFactory()
        Self.categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t = jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface(New RootStoreCategoryProperties.jinit_RootStoreCategoryProperties(transformInfoInterface_l, categoryPropertiesHashMap))
        Return Self
    End Method
    

    Method getInstance:CategoryPropertiesInterface()
        Try
            Return jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface(Self.categoryPropertiesInterface_RootStoreCategoryPropertiesFactory_t)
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

Type RootStoreCategoryPropertiesFactory_S
    Global jinst:RootStoreCategoryPropertiesFactory_S

    Function jc:RootStoreCategoryPropertiesFactory_S()
        If jinst = Null Then
            jinst = New RootStoreCategoryPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_RootStoreCategoryPropertiesFactory_categorypropertiesinterface:CategoryPropertiesInterface(o:Object)
    Return CategoryPropertiesInterface(o)
End Function

