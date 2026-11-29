' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses BasicArrayListD BasicArrayList NodeList Node ImageActionScriptOutputData Exception DomNodeHelper InputImageType ModDomHelper Document StringMaker

Type ImageTypes Extends JObject
    Field vector_ImageTypes:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageTypes()
        Self.vector_ImageTypes = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ImageTypes:ImageTypes()
        Self.jfields_ImageTypes()
        Return Self
    End Method
    

    Method jinit_ImageTypes:ImageTypes(node_l:Node)
        Self.jfields_ImageTypes()
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local childNode:Node = nodeList_l.item(index)
            If childNode.getNodeName().compareTo(ImageActionScriptOutputData_S.jc().TYPE_) = 0 Then
                Local nextImageTypeString:String = DomNodeHelper_S.getTextNodeValue(childNode)
                Self.getVector().add(InputImageType_S.getInstance(nextImageTypeString))
            Else
                Throw New Exception.jinit_Exception("ImageTypes Unknown Node")
            End If
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method getVector:BasicArrayList()
        Return Self.vector_ImageTypes
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local newNode:Node = document_l.createElement(ImageActionScriptOutputData_S.jc().TYPES)
        Local size:Int = Self.vector_ImageTypes.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local imageType:InputImageType = InputImageType(Self.vector_ImageTypes.get(index))
            newNode.appendChild(ModDomHelper_S.createTextNode(document_l, ImageActionScriptOutputData_S.jc().TYPE_, imageType.getName()))
                index :+ 1
            Wend
        End If
        Return newNode
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("ImageTypes: ")
        Local size:Int = Self.vector_ImageTypes.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local imageType:InputImageType = InputImageType(Self.vector_ImageTypes.get(index))
            stringBuffer.append(imageType.getName())
            If index < (size - 1) Then
                stringBuffer.append(", ")
            End If
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type ImageTypes_S
    Global jinst:ImageTypes_S

    Function jc:ImageTypes_S()
        If jinst = Null Then
            jinst = New ImageTypes_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function valueOf:ImageTypes(anyType:Object[])
        Local imageTypes_l:ImageTypes = New ImageTypes.jinit_ImageTypes()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < anyType.Length
            Local imageType:InputImageType = InputImageType_S.getInstance(String(anyType[index]))
            imageTypes_l.getVector().add(imageType)
                index :+ 1
            Wend
        End If
        Return imageTypes_l
    End Function
End Type

