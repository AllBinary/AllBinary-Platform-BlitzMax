' Generated Code Do Not Modify
' package org.allbinary.data.tree.dom
' juses DomNodeInterface TransformInterface BasicArrayList TransformDocumentInterface Directory TransformDocumentFactory AbFile Exception TransformInfoInterface Node FileDomDataModel Document XmlDocumentHelper

Type DirectoryDataModel Extends JObject Implements DomNodeInterface, TransformInterface
    Field fileBasicArrayList_DirectoryDataModel:BasicArrayList
    Field transformDocumentInterface_DirectoryDataModel_t:TransformDocumentInterface
    Field NO_TYPE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DirectoryDataModel()
        Self.NO_TYPE = 0
    End Method
    

    Method jinit_DirectoryDataModel:DirectoryDataModel(file:AbFile)
        Self.jfields_DirectoryDataModel()
        Self.fileBasicArrayList_DirectoryDataModel = Directory_S.getInstance().search(file)
        Self.transformDocumentInterface_DirectoryDataModel_t = jcast_DirectoryDataModel_transformdocumentinterface(TransformDocumentFactory_S.getInstance())
        Return Self
    End Method
    

    Method getTypeId:Int()
        Return Self.NO_TYPE
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Null
    End Method
    

    Method setTransformDocumentInterface(transformDocumentInterface_l:TransformDocumentInterface)
        Self.transformDocumentInterface_DirectoryDataModel_t = transformDocumentInterface_l
    End Method
    

    Method getTransformDocumentInterface:TransformDocumentInterface()
        Return Self.transformDocumentInterface_DirectoryDataModel_t
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local dirNode:Node = document_l.createElement("dir")
        Local size:Int = Self.fileBasicArrayList_DirectoryDataModel.size()
        Local nextFile:AbFile
        Local fileNode:Node
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            nextFile = AbFile(Self.fileBasicArrayList_DirectoryDataModel.get(index))
            fileNode = New FileDomDataModel.jinit_FileDomDataModel(nextFile).toXmlNode(document_l)
            dirNode.appendChild(fileNode)
                index :+ 1
            Wend
        End If
        Return dirNode
    End Method
    

    Method toXmlDoc:Document()
        Return Self.getTransformDocumentInterface().getDoc()
    End Method
    

    Method view:String()
        Local node_l:Node = Self.toXmlNode(Self.getTransformDocumentInterface().getDoc())
        Self.getTransformDocumentInterface().getBaseNode().appendChild(node_l)
        Return XmlDocumentHelper_S.toString(Self.getTransformDocumentInterface().getDoc())
    End Method
End Type

Type DirectoryDataModel_S
    Global jinst:DirectoryDataModel_S

    Function jc:DirectoryDataModel_S()
        If jinst = Null Then
            jinst = New DirectoryDataModel_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_DirectoryDataModel_transformdocumentinterface:TransformDocumentInterface(o:Object)
    Return TransformDocumentInterface(o)
End Function

