' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses CategoryFactoryInterface LogUtil CommonStrings RuntimeException CategoryInterface AbPath Node LogConfigTypes LogConfigTypeFactory CategoryPropertiesFactory CategoryPropertiesFactoryInterface Category Exception HashMap

Type CategoryAbstractFactory Extends JObject Implements CategoryFactoryInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryAbstractFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_CategoryAbstractFactory:CategoryAbstractFactory()
        Self.jfields_CategoryAbstractFactory()
        Return Self
    End Method
    

    Method getRootInstance:CategoryInterface()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRootInstance:CategoryInterface(categoryAbPath:AbPath)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRootInstanceFromNode:CategoryInterface(node_l:Node)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInstance:CategoryInterface(categoryName:String)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstance(String)")
            End If
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryName))
            Return CategoryInterface(New Category.jinit_Category(categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryName:String)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstance(CategoryInterface, CategoryInterface, String)")
            End If
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryName))
            Return CategoryInterface(New Category.jinit_Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(node_l:Node)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstance(Node)")
            End If
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(node_l))
            Return CategoryInterface(New Category.jinit_Category(categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(Node, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, node_l:Node)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstance(CategoryInterface, CategoryInterface, Node)")
            End If
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(node_l))
            Return CategoryInterface(New Category.jinit_Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:CategoryInterface(rootCategoryInterface:CategoryInterface, parentCategoryInterface:CategoryInterface, categoryPropertiesHashMap:HashMap)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getInstance(CategoryInterface, CategoryInterface, HashMap)")
            End If
            Local categoryPropertiesFactoryInterface_l:CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(New CategoryPropertiesFactory.jinit_CategoryPropertiesFactory(categoryPropertiesHashMap))
            Return CategoryInterface(New Category.jinit_Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface_l))
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type CategoryAbstractFactory_S
    Global jinst:CategoryAbstractFactory_S

    Function jc:CategoryAbstractFactory_S()
        If jinst = Null Then
            jinst = New CategoryAbstractFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

