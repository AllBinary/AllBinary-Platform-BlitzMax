' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses CategoryPropertiesFactoryInterface LogUtil CategoryPropertiesInterface CategoryProperties Node HashMap CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type CategoryPropertiesFactory Extends JObject Implements CategoryPropertiesFactoryInterface
    Field logUtil_t:LogUtil
    Field categoryPropertiesInterface_CategoryPropertiesFactory_t:CategoryPropertiesInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryPropertiesFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryPropertiesFactory:CategoryPropertiesFactory(name:String)
        Self.jfields_CategoryPropertiesFactory()
        Self.categoryPropertiesInterface_CategoryPropertiesFactory_t = jcast_CategoryPropertiesFactory_categorypropertiesinterface(New CategoryProperties.jinit_CategoryProperties(name))
        Return Self
    End Method
    

    Method jinit_CategoryPropertiesFactory:CategoryPropertiesFactory(node_l:Node)
        Self.jfields_CategoryPropertiesFactory()
        Self.categoryPropertiesInterface_CategoryPropertiesFactory_t = jcast_CategoryPropertiesFactory_categorypropertiesinterface(New CategoryProperties.jinit_CategoryProperties(node_l))
        Return Self
    End Method
    

    Method jinit_CategoryPropertiesFactory:CategoryPropertiesFactory(categoryPropertiesHashMap:HashMap)
        Self.jfields_CategoryPropertiesFactory()
        Self.categoryPropertiesInterface_CategoryPropertiesFactory_t = jcast_CategoryPropertiesFactory_categorypropertiesinterface(New CategoryProperties.jinit_CategoryProperties(categoryPropertiesHashMap))
        Return Self
    End Method
    

    Method getInstance:CategoryPropertiesInterface()
        Try
            Return jcast_CategoryPropertiesFactory_categorypropertiesinterface(Self.categoryPropertiesInterface_CategoryPropertiesFactory_t)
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

Type CategoryPropertiesFactory_S
    Global jinst:CategoryPropertiesFactory_S

    Function jc:CategoryPropertiesFactory_S()
        If jinst = Null Then
            jinst = New CategoryPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CategoryPropertiesFactory_categorypropertiesinterface:CategoryPropertiesInterface(o:Object)
    Return CategoryPropertiesInterface(o)
End Function

