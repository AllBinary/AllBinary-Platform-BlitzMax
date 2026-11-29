' Generated Code Do Not Modify
' package org.allbinary.data.tree.category
' juses CategoryModifierTree CategoryLoaderInterface LogUtil LogConfigTypes LogConfigTypeFactory CategoryFactoryInterface Exception AbFile AbPath CryptFileReader CategoryData DomDocumentHelper Document CategoryInterface DomSearchHelper Node NodeList CategoryProperties CategoryPropertiesInterface

Type CategoryLoader Extends CategoryModifierTree Implements CategoryLoaderInterface
    ' logUtil is the field of CategoryModifierTree

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryLoader()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryLoader:CategoryLoader(categoryFactoryInterface_l:CategoryFactoryInterface)
        Self.jinit_CategoryModifierTree(categoryFactoryInterface_l)
        Self.jfields_CategoryLoader()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().CATEGORY) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")
        End If
        Return Self
    End Method
    

    Method getDoc:Document(categoryInterface_l:CategoryInterface)
        Try
            If categoryInterface_l.getProperties().getPath(categoryInterface_l.getHierarchy()) <> Null Then
                If categoryInterface_l.getHierarchy().getLevel() = 1 Then
                    Local rootAbFile:AbFile = AbFile_S.createAbFileFromAbPath(categoryInterface_l.getRootFilePath())
                    If (Not rootAbFile.isDirectory()) Then
                        rootAbFile.mkdirs()
                        If (Not rootAbFile.isDirectory()) Then
                            Throw New Exception.jinit_Exception("Could Not Create Directory")
                        End If
                        Self.save(categoryInterface_l)
                    End If
                End If
                Local fileAbPath:AbPath = categoryInterface_l.getFilePath()
                Local cryptFileReader_l:CryptFileReader = New CryptFileReader.jinit_CryptFileReader(CategoryData_S.getInstance().UNCRYPTED_EXTENSION, CategoryData_S.getInstance().ENCRYPTED_EXTENSION)
                Local document_l:Document = DomDocumentHelper_S.create(cryptFileReader_l.get(fileAbPath))
                Return document_l
            Else
                Throw New Exception.jinit_Exception("Null Category")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Try
                    categoryInterface_l.log()
                Catch e2:Exception
                    Self.logUtil_t.put("Could Not Log Category", Self, "getDoc", e)
                End Try
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "getDoc", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method get:CategoryInterface(categoryInterface_l:CategoryInterface)
        Try
            Local document_l:Document = Self.getDoc(categoryInterface_l)
            Local categoryNode:Node = DomSearchHelper_S.getNode(CategoryData_S.getInstance().NAME, document_l.getChildNodes())
            Return Self.addProperties(categoryInterface_l, categoryNode.getChildNodes())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method get:CategoryInterface(document_l:Document)
        Try
            Local categoryNode:Node = DomSearchHelper_S.getNode(CategoryData_S.getInstance().NAME, document_l.getChildNodes())
            Local loadedCategoryInterface:CategoryInterface = Self.categoryFactoryInterface_t.getRootInstanceFromNode(categoryNode)
            Return Self.addProperties(loadedCategoryInterface, categoryNode.getChildNodes())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getAll:CategoryInterface(categoryInterface_l:CategoryInterface)
        Try
            Local document_l:Document = Self.getDoc(categoryInterface_l)
            Return Self.getAll(document_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getAll:CategoryInterface(document_l:Document)
        Try
            Local categoryNode:Node = DomSearchHelper_S.getNode(CategoryData_S.getInstance().NAME, document_l.getChildNodes())
            Local loadedCategoryInterface:CategoryInterface = Self.categoryFactoryInterface_t.getRootInstanceFromNode(categoryNode)
            Return Self.addProperties(loadedCategoryInterface, categoryNode.getChildNodes())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getAll:CategoryInterface(parentCategoryInterface:CategoryInterface, categoryNodeList:NodeList)
        Try
            If categoryNodeList <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < categoryNodeList.getLength()
                    Local categoryNode:Node = categoryNodeList.item(index)
                    If (categoryNode <> Null) And (categoryNode.getNodeName().compareTo(CategoryData_S.getInstance().NAME) = 0) Then
                        Local categoryInterface_l:CategoryInterface = CategoryInterface(Self.categoryFactoryInterface_t.getInstance(parentCategoryInterface.getHierarchy().getRoot(), parentCategoryInterface, categoryNode))
                        parentCategoryInterface.addChild(categoryInterface_l)
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            Return parentCategoryInterface
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method addProperties:CategoryInterface(loadedCategoryInterface:CategoryInterface, categoryNodeList:NodeList)
        Try
            If categoryNodeList <> Null Then
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < categoryNodeList.getLength()
                    Local categoryNode:Node = categoryNodeList.item(index)
                    If (categoryNode <> Null) And (categoryNode.getNodeName().compareTo(CategoryData_S.getInstance().NAME) = 0) Then
                        Local categoryPropertiesInterface_l:CategoryPropertiesInterface = CategoryPropertiesInterface(New CategoryProperties.jinit_CategoryProperties(categoryNode))
                        loadedCategoryInterface.addChildProperty(categoryPropertiesInterface_l)
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            Return loadedCategoryInterface
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type CategoryLoader_S
    Global jinst:CategoryLoader_S

    Function jc:CategoryLoader_S()
        If jinst = Null Then
            jinst = New CategoryLoader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

