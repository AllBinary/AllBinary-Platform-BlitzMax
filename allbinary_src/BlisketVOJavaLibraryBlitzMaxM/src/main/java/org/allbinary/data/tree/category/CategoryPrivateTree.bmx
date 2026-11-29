' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses LogUtil CategoryFactoryInterface LogConfigTypes LogConfigTypeFactory CommonStrings CategoryComponent Document CryptFileWriter CategoryData CategoryInterface Exception AbFile

Type CategoryPrivateTree Extends JObject
    Field logUtil_t:LogUtil
    Field categoryFactoryInterface_t:CategoryFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryPrivateTree()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryPrivateTree:CategoryPrivateTree(categoryFactoryInterface_l:CategoryFactoryInterface)
        Self.jfields_CategoryPrivateTree()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")
        End If
        Self.categoryFactoryInterface_t = categoryFactoryInterface_l
        Return Self
    End Method
    

    Method save(categoryInterface_l:CategoryInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("Saving Category File: " + JR.str(categoryInterface_l.getFilePath()), Self, "save()")
        End If
        Local document_l:Document = New CategoryComponent.jinit_CategoryComponent(categoryInterface_l).toXmlDoc()
        Local cryptFileWriter_l:CryptFileWriter = New CryptFileWriter.jinit_CryptFileWriter(CategoryData_S.getInstance().UNCRYPTED_EXTENSION, CategoryData_S.getInstance().ENCRYPTED_EXTENSION)
        cryptFileWriter_l.write(categoryInterface_l.getFilePath(), document_l)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("end", Self, "save()")
        End If
    End Method
    

    Method delete_(categoryInterface_l:CategoryInterface)
        If categoryInterface_l.isLeaf() Then
            Local categoryFile:AbFile = AbFile_S.createAbFileFromAbPath(categoryInterface_l.getFilePath())
            If categoryFile.delete_() Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF("Removed: " + JR.str(categoryInterface_l.getFilePath()), Self, "delete(CategoryInterface)")
                End If
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF("Not a leaf unable to remove", Self, "delete(CategoryInterface)")
            End If
        End If
    End Method
End Type

Type CategoryPrivateTree_S
    Global jinst:CategoryPrivateTree_S

    Function jc:CategoryPrivateTree_S()
        If jinst = Null Then
            jinst = New CategoryPrivateTree_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

