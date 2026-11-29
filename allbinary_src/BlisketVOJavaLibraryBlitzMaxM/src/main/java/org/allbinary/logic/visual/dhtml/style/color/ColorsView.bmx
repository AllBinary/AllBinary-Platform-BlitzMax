' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.color
' juses DomNodeInterface CommonPhoneStrings StringMaker JInteger ModDomHelper ColorData Node Document Exception ColorsData

Type ColorsView Extends JObject Implements DomNodeInterface
    Field commonPhoneStrings_ColorsView_t:CommonPhoneStrings
    Field HEXRADIX_ColorsView:Int
    Field MAX_ColorsView:Int
    Field delta:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorsView()
        Self.commonPhoneStrings_ColorsView_t = CommonPhoneStrings_S.getInstance()
        Self.HEXRADIX_ColorsView = 16
        Self.MAX_ColorsView = 255
        Self.delta = 20
    End Method
    

    Method jinit_ColorsView:ColorsView()
        Self.jfields_ColorsView()
        Return Self
    End Method
    

    Method getColorNode:Node(document_l:Document, redIndex:Int, greenIndex:Int, blueIndex:Int)
        Local hexColorStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If redIndex < Self.HEXRADIX_ColorsView Then
            hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
        End If
        hexColorStringBuffer.append(JInteger_S.toString(redIndex, Self.HEXRADIX_ColorsView))
        If greenIndex < Self.HEXRADIX_ColorsView Then
            hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
        End If
        hexColorStringBuffer.append(JInteger_S.toString(greenIndex, Self.HEXRADIX_ColorsView))
        If blueIndex < Self.HEXRADIX_ColorsView Then
            hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
        End If
        hexColorStringBuffer.append(JInteger_S.toString(blueIndex, Self.HEXRADIX_ColorsView))
        Local colorNode:Node = ModDomHelper_S.createNameValueNodes(document_l, ColorData_S.getInstance().NAME, hexColorStringBuffer.toString())
        Return colorNode
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, ColorsData_S.getInstance().NAME, "RGB Colors In Hex")
        Local blackNode:Node = ModDomHelper_S.createNameValueNodes(document_l, ColorData_S.getInstance().NAME, "000000")
        node_l.appendChild(blackNode)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.MAX_ColorsView
            Local hexColorStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If index < Self.HEXRADIX_ColorsView Then
                hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
            End If
            hexColorStringBuffer.append(JInteger_S.toString(index, Self.HEXRADIX_ColorsView))
            If index < Self.HEXRADIX_ColorsView Then
                hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
            End If
            hexColorStringBuffer.append(JInteger_S.toString(index, Self.HEXRADIX_ColorsView))
            If index < Self.HEXRADIX_ColorsView Then
                hexColorStringBuffer.append(Self.commonPhoneStrings_ColorsView_t.ZERO)
            End If
            hexColorStringBuffer.append(JInteger_S.toString(index, Self.HEXRADIX_ColorsView))
            Local colorNode:Node = ModDomHelper_S.createNameValueNodes(document_l, ColorData_S.getInstance().NAME, hexColorStringBuffer.toString())
            node_l.appendChild(colorNode)
                index :+ Self.delta
            Wend
        End If
        Local whiteNode:Node = ModDomHelper_S.createNameValueNodes(document_l, ColorData_S.getInstance().NAME, "FFFFFF")
        node_l.appendChild(whiteNode)
        If 1 Then
            Local blueIndex:Int = Self.MAX_ColorsView / 2
            #jl2
            While blueIndex < Self.MAX_ColorsView
            If 1 Then
                Local greenIndex:Int = 0
                #jl3
                While greenIndex < (Self.MAX_ColorsView / 2)
                If 1 Then
                    Local redIndex:Int = 0
                    #jl4
                    While redIndex < (Self.MAX_ColorsView / 2)
                    node_l.appendChild(Self.getColorNode(document_l, redIndex, greenIndex, blueIndex))
                        redIndex :+ Self.delta
                    Wend
                End If
                    greenIndex :+ Self.delta
                Wend
            End If
                blueIndex :+ Self.delta
            Wend
        End If
        If 1 Then
            Local redIndex:Int = Self.MAX_ColorsView / 2
            #jl5
            While redIndex < Self.MAX_ColorsView
            If 1 Then
                Local greenIndex:Int = 0
                #jl6
                While greenIndex < (Self.MAX_ColorsView / 2)
                If 1 Then
                    Local blueIndex:Int = 0
                    #jl7
                    While blueIndex < (Self.MAX_ColorsView / 2)
                    node_l.appendChild(Self.getColorNode(document_l, redIndex, greenIndex, blueIndex))
                        blueIndex :+ Self.delta
                    Wend
                End If
                    greenIndex :+ Self.delta
                Wend
            End If
                redIndex :+ Self.delta
            Wend
        End If
        If 1 Then
            Local greenIndex:Int = Self.MAX_ColorsView / 2
            #jl8
            While greenIndex < Self.MAX_ColorsView
            If 1 Then
                Local redIndex:Int = 0
                #jl9
                While redIndex < (Self.MAX_ColorsView / 2)
                If 1 Then
                    Local blueIndex:Int = 0
                    #jl10
                    While blueIndex < (Self.MAX_ColorsView / 2)
                    node_l.appendChild(Self.getColorNode(document_l, redIndex, greenIndex, blueIndex))
                        blueIndex :+ Self.delta
                    Wend
                End If
                    redIndex :+ Self.delta
                Wend
            End If
                greenIndex :+ Self.delta
            Wend
        End If
        If 1 Then
            Local greenIndex:Int = 0
            #jl11
            While greenIndex < Self.MAX_ColorsView
            If 1 Then
                Local redIndex:Int = 0
                #jl12
                While redIndex < Self.MAX_ColorsView
                If 1 Then
                    Local blueIndex:Int = 0
                    #jl13
                    While blueIndex < Self.MAX_ColorsView
                    node_l.appendChild(Self.getColorNode(document_l, redIndex, greenIndex, blueIndex))
                        blueIndex :+ 2 * Self.delta
                    Wend
                End If
                    redIndex :+ 2 * Self.delta
                Wend
            End If
                greenIndex :+ 2 * Self.delta
            Wend
        End If
        Return node_l
    End Method
End Type

Type ColorsView_S
    Global jinst:ColorsView_S

    Function jc:ColorsView_S()
        If jinst = Null Then
            jinst = New ColorsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

