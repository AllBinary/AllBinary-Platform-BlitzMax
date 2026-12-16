' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses CommonSeps PositionStrings StringMaker StringUtil ABHashtable

Type LayerUtil Extends JObject

    Method jinit_LayerUtil:LayerUtil()
        Return Self
    End Method
End Type

Type LayerUtil_S
    Global jinst:LayerUtil_S
    Field HASHTABLE_t:String

    Function jc:LayerUtil_S()
        If jinst = Null Then
            jinst = New LayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.HASHTABLE_t = "Hashtable: "
    End Method
    

    Function toString:String(hashtable:ABHashtable, x:Int, y:Int, z:Int)
        Local commonSeps_l:CommonSeps = CommonSeps(CommonSeps_S.getInstance())
        Local positionStrings_l:PositionStrings = PositionStrings(PositionStrings_S.getInstance())
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(LayerUtil_S.jc().HASHTABLE_t)
        stringBuffer.append(StringUtil_S.getInstance().toString(hashtable))
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.appendint(x)
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.appendint(y)
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.appendint(z)
        Return stringBuffer.toString()
    End Function
End Type

