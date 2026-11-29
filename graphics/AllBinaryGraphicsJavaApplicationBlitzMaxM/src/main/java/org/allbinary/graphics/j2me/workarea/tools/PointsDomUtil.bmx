' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses PointsUtil JDouble PointFactory BasicArrayList WorkAreaJPanel Document Node GPoint CanvasDom Exception PositionStrings JInteger

Type PointsDomUtil Extends JObject
    Field LINES:String
    Field POINTONE:String
    Field POINTTWO:String
    Field ROTATEDPOINTONE_PointsDomUtil:String
    Field ROTATEDPOINTTWO_PointsDomUtil:String
    Field LINE_PointsDomUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PointsDomUtil()
        Self.LINES = "lines"
        Self.POINTONE = "pointOne"
        Self.POINTTWO = "pointTwo"
        Self.ROTATEDPOINTONE_PointsDomUtil = "rotatedPointOne"
        Self.ROTATEDPOINTTWO_PointsDomUtil = "rotatedPointTwo"
        Self.LINE_PointsDomUtil = "line"
    End Method

    Method jinit_PointsDomUtil:PointsDomUtil()
        Self.jfields_PointsDomUtil()
        Return Self
    End Method
    

    Method toDom:Node(canvasDom_l:CanvasDom, pointVector:BasicArrayList)
        Local tempPointVector:BasicArrayList = PointsUtil_S.getInstance().doTransforms(pointVector, New JDouble.jinit_JDouble(canvasDom_l.getAngle()), PointFactory_S.getInstance().createXY(canvasDom_l.getDimension().getWidth(), canvasDom_l.getDimension().getHeight()))
        Local document_l:Document = WorkAreaJPanel_S.getDocument()
        Local linesNode:Node = Node(document_l.createElement(Self.LINES))
        Local size2:Int = tempPointVector.size()
        Local size:Int = pointVector.size()
        Local firstPoint:GPoint = Null
        Local rotatedFirstPoint:GPoint = Null
        Local index:Int = 0
        If (index < size) And (index < size2) Then
            rotatedFirstPoint = GPoint(tempPointVector.get(index))
            firstPoint = GPoint(pointVector.get(index))
            index :+ 1
        End If
        #jl1
        While (index < size) And (index < size2)
            Local lineNode:Node = Node(document_l.createElement(Self.LINE_PointsDomUtil))
            Local rotatedSecondPoint:GPoint = GPoint(tempPointVector.get(index))
            Local secondPoint:GPoint = GPoint(pointVector.get(index))
            Local pointOneNode:Node = Self.getPointNode(firstPoint, Self.POINTONE)
            Local pointTwoNode:Node = Self.getPointNode(secondPoint, Self.POINTTWO)
            Local rotatedPointOneNode:Node = Self.getPointNode(rotatedFirstPoint, Self.ROTATEDPOINTONE_PointsDomUtil)
            Local rotatedPointTwoNode:Node = Self.getPointNode(rotatedSecondPoint, Self.ROTATEDPOINTTWO_PointsDomUtil)
            lineNode.appendChild(pointOneNode)
            lineNode.appendChild(pointTwoNode)
            lineNode.appendChild(rotatedPointOneNode)
            lineNode.appendChild(rotatedPointTwoNode)
            firstPoint = secondPoint
            rotatedFirstPoint = rotatedSecondPoint
            linesNode.appendChild(lineNode)
            index :+ 1
        Wend
        Return linesNode
    End Method
    

    Method getPointNode:Node(point:GPoint, pointName:String)
        Local document_l:Document = WorkAreaJPanel_S.getDocument()
        Local pointNode:Node = Node(document_l.createElement(pointName))
        Local xNode:Node = Node(document_l.createElement(PositionStrings_S.getInstance().X))
        Local xTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(point.getX())))
        xNode.appendChild(xTextNode)
        Local yNode:Node = Node(document_l.createElement(PositionStrings_S.getInstance().Y))
        Local yTextNode:Node = Node(document_l.createTextNode(JInteger_S.toString(point.getY())))
        yNode.appendChild(yTextNode)
        pointNode.appendChild(xNode)
        pointNode.appendChild(yNode)
        Return pointNode
    End Method
End Type

Type PointsDomUtil_S
    Global jinst:PointsDomUtil_S
    Field instance:PointsDomUtil

    Function jc:PointsDomUtil_S()
        If jinst = Null Then
            jinst = New PointsDomUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PointsDomUtil.jinit_PointsDomUtil()
    End Method
    

    Function getInstance:PointsDomUtil()
        Return PointsDomUtil_S.jc().instance
    End Function
End Type

