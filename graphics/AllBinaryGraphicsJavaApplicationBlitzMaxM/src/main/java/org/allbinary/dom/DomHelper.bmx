' Generated Code Do Not Modify
' package org.allbinary.dom
' juses LogUtil DocumentBuilderFactory DocumentBuilder Document Exception File DOMSource ByteArrayOutputStream StreamResult TransformerFactory Transformer Node NodeList BasicArrayListD BasicArrayList

Type DomHelper Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DomHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DomHelper:DomHelper()
        Self.jfields_DomHelper()
        Return Self
    End Method
    

    Method createDocument:Document()
        Try
            Local factory:DocumentBuilderFactory = DocumentBuilderFactory_S.newInstance()
            Local builder:DocumentBuilder = factory.newDocumentBuilder()
            Local document_l:Document = builder.newDocument()
            Return document_l
        Catch e:Exception
            Return Null
        End Try
        Return Null
    End Method
    

    Method createDocument:Document(xmlFile:File)
        Try
            Local factory:DocumentBuilderFactory = DocumentBuilderFactory_S.newInstance()
            Local builder:DocumentBuilder = factory.newDocumentBuilder()
            Local document_l:Document = builder.parse(xmlFile)
            Return document_l
        Catch e:Exception
            Throw e
        End Try
        Return Null
    End Method
    

    Method toString:String(document_l:Document)
        Try
            Local domSource_l:DOMSource = New DOMSource.jinit_DOMSource(document_l)
            Local byteArrayOutputStream_l:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            Local streamResult_l:StreamResult = New StreamResult.jinit_StreamResult(byteArrayOutputStream_l)
            Local copyTransformerFactory:TransformerFactory = TransformerFactory_S.newInstance()
            Local copyTransformer:Transformer = copyTransformerFactory.newTransformer()
            copyTransformer.transform(domSource_l, streamResult_l)
            Return byteArrayOutputStream_l.toString()
        Catch e:Exception
            Throw e
        End Try
        Return ""
    End Method
    

    Method save(file_l:File, document_l:Document)
        Try
            Local copyTransformerFactory:TransformerFactory = TransformerFactory_S.newInstance()
            Local copyTransformer:Transformer = copyTransformerFactory.newTransformer()
            Local domSource_l:DOMSource = New DOMSource.jinit_DOMSource(document_l)
            file_l.createNewFile()
            Local streamResult_l:StreamResult = New StreamResult.jinit_StreamResult(file_l)
            copyTransformer.transform(domSource_l, streamResult_l)
        Catch e:Exception
            Throw e
        End Try
    End Method
    

    Method getChildNodeList:NodeList(nodeName:String, nodeList_l:NodeList)
        Local numberOfNodes:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfNodes
            Local node_l:Node = nodeList_l.item(index)
            If node_l.getNodeName().compareTo(nodeName) = 0 Then
                Return node_l.getChildNodes()
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(nodeName + " Node Not Found")
    End Method
    

    Method getChildrenWithoutTextNodes:BasicArrayList(nodeName:String, nodeList_l:NodeList)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local childNodeList:NodeList = Self.getChildNodeList(nodeName, nodeList_l)
        Local numberOfChildren:Int = childNodeList.getLength()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < numberOfChildren
            Local node_l:Node = childNodeList.item(index)
            If node_l.getNodeType() <> Node_S.jc().TEXT_NODE Then
                list.add(node_l)
            End If
                index :+ 1
            Wend
        End If
        Return list
    End Method
    

    Method getWithoutTextNodes:BasicArrayList(nodeList_l:NodeList)
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local numberOfChildren:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < numberOfChildren
            Local node_l:Node = nodeList_l.item(index)
            If node_l.getNodeType() <> Node_S.jc().TEXT_NODE Then
                list.add(node_l)
            End If
                index :+ 1
            Wend
        End If
        Return list
    End Method
    

    Method searchNodeList:Node(nodeName:String, nodeList_l:NodeList)
        Local numberOfNodes:Int = nodeList_l.getLength()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < numberOfNodes
            Local node_l:Node = nodeList_l.item(index)
            Self.logUtil_t.putF("NodeName: " + JR.str(node_l.getNodeName()), Self, "searchNodeList")
            If node_l.getNodeName().compareTo(nodeName) = 0 Then
                Return node_l
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(nodeName + " Node Not Found in search")
    End Method
    

    Method searchNodeList:Node(nodeName:String, nodeList_l:BasicArrayList)
        Local numberOfNodes:Int = nodeList_l.size()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < numberOfNodes
            Local node_l:Node = Node(nodeList_l.get(index))
            Self.logUtil_t.putF("NodeName: " + JR.str(node_l.getNodeName()), Self, "searchNodeList")
            If node_l.getNodeName().compareTo(nodeName) = 0 Then
                Return node_l
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception(nodeName + " Node Not Found in search")
    End Method
End Type

Type DomHelper_S
    Global jinst:DomHelper_S
    Field instance:DomHelper

    Function jc:DomHelper_S()
        If jinst = Null Then
            jinst = New DomHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DomHelper.jinit_DomHelper()
    End Method
    

    Function getInstance:DomHelper()
        Return DomHelper_S.jc().instance
    End Function
End Type

