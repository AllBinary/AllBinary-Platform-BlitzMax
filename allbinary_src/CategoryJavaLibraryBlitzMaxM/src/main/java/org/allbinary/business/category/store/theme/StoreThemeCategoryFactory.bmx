' Generated Code Do Not Modify
' package org.allbinary.business.category.store.theme
' juses CategoryFactoryInterface LogUtil CommonStrings TransformInfoInterface LogConfigTypes LogConfigTypeFactory RootStoreThemeCategoryPropertiesFactory CategoryPropertiesFactoryInterface StoreThemeCategory CategoryInterface Exception CategoryUtil AbPath StringUtil Node CategoryPropertiesFactory HashMap

Type StoreThemeCategoryFactory Extends JObject Implements CategoryFactoryInterface
    Field logUtil_t:LogUtil
    Field commonStrings_StoreThemeCategoryFactory_t:CommonStrings
    Field transformInfoInterface_StoreThemeCategoryFactory_t:TransformInfoInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreThemeCategoryFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_StoreThemeCategoryFactory_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_StoreThemeCategoryFactory:StoreThemeCategoryFactory(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_StoreThemeCategoryFactory()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(Self.commonStrings_StoreThemeCategoryFactory_t.START, Self, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        End If
        Self.transformInfoInterface_StoreThemeCategoryFactory_t = transformInfoInterface_l
        Return Self
    End Method
    

    Method getRootInstance:CategoryInterface()
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreThemeCategoryPropertiesFactory.jinit_RootStoreThemeCategoryPropertiesFactory(Self.transformInfoInterface_StoreThemeCategoryFactory_t))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryPropertiesFactoryInterface_l, 0))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getRootInstance()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRootInstance:CategoryInterface(categoryAbPath:AbPath)
        Try
            Local level:Int = CategoryUtil_S.getPathLevel(categoryAbPath)
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreThemeCategoryPropertiesFactory.jinit_RootStoreThemeCategoryPropertiesFactory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryAbPath))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getRootInstance(String)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRootInstanceFromNode:CategoryInterface(node_l:Node)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New RootStoreThemeCategoryPropertiesFactory.jinit_RootStoreThemeCategoryPropertiesFactory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, node_l))
            Local categoryPath:AbPath = New AbPath.jinit_AbPath(CategoryUtil_S.getNameFromNode(node_l), StringUtil_S.getInstance().EMPTY_STRING)
            Local level:Int = CategoryUtil_S.getPathLevel(categoryPath)
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, node_l, categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getRootInstance(node)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(categoryPath:String, level:Int)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryPath))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPath:String)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryPath))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(node_l:Node, level:Int)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(node_l))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(Node, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, node_l:Node)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(node_l))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(categoryPropertiesHashMap:HashMap, level:Int)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryPropertiesHashMap))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, categoryPropertiesFactoryInterface_l, level))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(HashMap)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesHashMap:HashMap)
        Try
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryPropertiesHashMap))
            Return CategoryInterface(New StoreThemeCategory.jinit_StoreThemeCategory(Self.transformInfoInterface_StoreThemeCategoryFactory_t, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_StoreThemeCategoryFactory_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StoreThemeCategoryFactory_S
    Global jinst:StoreThemeCategoryFactory_S

    Function jc:StoreThemeCategoryFactory_S()
        If jinst = Null Then
            jinst = New StoreThemeCategoryFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

