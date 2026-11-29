' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses BasicDecimal StringMaker PositionStrings CommonSeps

Type Vertex Extends JObject
    Field x:BasicDecimal
    Field y:BasicDecimal
    Field z:BasicDecimal

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Vertex()
        Self.x = New BasicDecimal.jinit_BasicDecimal(0)
        Self.y = New BasicDecimal.jinit_BasicDecimal(0)
        Self.z = New BasicDecimal.jinit_BasicDecimal(0)
    End Method
    

    Method jinit_Vertex:Vertex()
        Self.jfields_Vertex()
        Return Self
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local positionStrings_l:PositionStrings = PositionStrings_S.getInstance()
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.append(Self.x.toString())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.append(Self.y.toString())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.append(Self.z.toString())
        Return stringBuffer.toString()
    End Method
End Type

Type Vertex_S
    Global jinst:Vertex_S

    Function jc:Vertex_S()
        If jinst = Null Then
            jinst = New Vertex_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

