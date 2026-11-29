' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses CategoryPrivateTree CategoryModifierTreeInterface LogUtil CommonStrings Directory LogConfigTypes LogConfigTypeFactory CategoryFactoryInterface Exception AbPath StringUtil CategoryInterface

Type CategoryModifierTree Extends CategoryPrivateTree Implements CategoryModifierTreeInterface
    ' logUtil is the field of CategoryPrivateTree
    Field commonStrings_t:CommonStrings
    Field directory_CategoryModifierTree_t:Directory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryModifierTree()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.directory_CategoryModifierTree_t = Directory_S.getInstance()
    End Method
    

    Method jinit_CategoryModifierTree:CategoryModifierTree(categoryFactoryInterface_l:CategoryFactoryInterface)
        Self.jinit_CategoryPrivateTree(categoryFactoryInterface_l)
        Self.jfields_CategoryModifierTree()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)")
        End If
        Return Self
    End Method
    

    Method insert(parentCategoryInterface:CategoryInterface, newChildCategoryInterface:CategoryInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                Self.logUtil_t.putF("Inserting", Self, "insert()")
            End If
            If parentCategoryInterface.isValid().booleanValue() Then
                parentCategoryInterface.addChild(newChildCategoryInterface)
                Local directoryToBeCreatedAbPath:AbPath = New AbPath.jinit_AbPath(newChildCategoryInterface.getRootFilePath().toString() + newChildCategoryInterface.getPath().toString(), StringUtil_S.getInstance().EMPTY_STRING)
                Self.directory_CategoryModifierTree_t.create(directoryToBeCreatedAbPath)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
                    Self.logUtil_t.putF("Saving", Self, "insert()")
                End If
                Self.save(parentCategoryInterface)
                Self.save(newChildCategoryInterface)
            Else
                Throw New Exception.jinit_Exception("Will Not Add Null Category")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "insert", e)
            End If
        End Try
    End Method
    

    Method delete_(parentCategoryInterface:CategoryInterface, existingChildCategoryInterface:CategoryInterface)
        Try
            If parentCategoryInterface.isValid().booleanValue() Then
                parentCategoryInterface.addChild(existingChildCategoryInterface)
                Local directoryToBeDeletedAbPath:AbPath = New AbPath.jinit_AbPath(existingChildCategoryInterface.getRootFilePath().toString() + existingChildCategoryInterface.getPath().toString(), StringUtil_S.getInstance().EMPTY_STRING)
                Self.delete_(existingChildCategoryInterface)
                parentCategoryInterface.removeChild(existingChildCategoryInterface)
                Self.save(parentCategoryInterface)
                Self.directory_CategoryModifierTree_t.remove(directoryToBeDeletedAbPath)
            Else
                Throw New Exception.jinit_Exception("Will Not Add Null Category")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
End Type

Type CategoryModifierTree_S
    Global jinst:CategoryModifierTree_S

    Function jc:CategoryModifierTree_S()
        If jinst = Null Then
            jinst = New CategoryModifierTree_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

