' Generated Code Do Not Modify
' package org.allbinary.business.category.store
' juses CategoryAbstractFactory CategoryFactoryInterface LogUtil TransformInfoInterface LogConfigTypes LogConfigTypeFactory RootStoreCategoryPropertiesFactory CategoryPropertiesFactoryInterface Category CategoryInterface Exception CategoryUtil AbPath StringUtil Node

Type StoreCategoryFactory Extends CategoryAbstractFactory
    ' logUtil is the field of CategoryAbstractFactory
    Field transformInfoInterface_StoreCategoryFactory_t:TransformInfoInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreCategoryFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreCategoryFactory:StoreCategoryFactory(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_CategoryAbstractFactory()
        Self.jfields_StoreCategoryFactory()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        End If
        Self.transformInfoInterface_StoreCategoryFactory_t = transformInfoInterface_l
        Return Self
    End Method
    

    Method getRootInstance:CategoryInterface()
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreCategoryPropertiesFactory.jinit_RootStoreCategoryPropertiesFactory(Self.transformInfoInterface_StoreCategoryFactory_t))
            Return CategoryInterface(New Category.jinit_Category(categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRootInstance:CategoryInterface(categoryPath:AbPath)
        Try
            Local level:Int = CategoryUtil_S.getPathLevel(categoryPath)
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreCategoryPropertiesFactory.jinit_RootStoreCategoryPropertiesFactory(Self.transformInfoInterface_StoreCategoryFactory_t, categoryPath))
            Return CategoryInterface(New Category.jinit_Category(categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRootInstanceFromNode:CategoryInterface(node_l:Node)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreCategoryPropertiesFactory.jinit_RootStoreCategoryPropertiesFactory(Self.transformInfoInterface_StoreCategoryFactory_t, node_l))
            Local categoryPath:AbPath = New AbPath.jinit_AbPath(CategoryUtil_S.getNameFromNode(node_l), StringUtil_S.getInstance().EMPTY_STRING)
            Local level:Int = CategoryUtil_S.getPathLevel(categoryPath)
            Return CategoryInterface(New Category.jinit_Category(categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StoreCategoryFactory_S
    Global jinst:StoreCategoryFactory_S

    Function jc:StoreCategoryFactory_S()
        If jinst = Null Then
            jinst = New StoreCategoryFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

