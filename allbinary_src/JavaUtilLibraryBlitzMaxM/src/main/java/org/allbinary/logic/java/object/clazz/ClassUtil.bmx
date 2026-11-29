' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType.clazz
' juses StringMaker InterfaceUtil ConstructorUtil MethodUtil

Type ClassUtil Extends JObject
    

    Method jinit_ClassUtil:ClassUtil()
        Return Self
    End Method
End Type

Type ClassUtil_S
    Global jinst:ClassUtil_S

    Function jc:ClassUtil_S()
        If jinst = Null Then
            jinst = New ClassUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function viewAll:String(anyType:Object, lineBreak:String)
        If anyType <> Null Then
            Return ClassUtil_S.viewAll(JR.className(anyType), lineBreak)
        Else
            Return "Object Null"
        End If
        Return ""
    End Function
    

    Function viewAll:String(myClass:String, lineBreak:String)
        If myClass <> Null Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local classes:String[] = myClass.getClasses()
            stringBuffer.append(lineBreak)
            stringBuffer.append("Class: ")
            stringBuffer.append(myClass)
            stringBuffer.append(" uses ")
            stringBuffer.appendint(classes.Length)
            stringBuffer.append(" other classes")
            stringBuffer.append(lineBreak)
            stringBuffer.append(lineBreak)
            stringBuffer.append("Classes: ")
            stringBuffer.append(lineBreak)
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < classes.Length
                stringBuffer.append("Class: ")
                stringBuffer.append(classes[index].getName())
                stringBuffer.append(lineBreak)
                    index :+ 1
                Wend
            End If
            stringBuffer.append(InterfaceUtil_S.viewAll(myClass, lineBreak))
            stringBuffer.append(lineBreak)
            stringBuffer.append(ConstructorUtil_S.viewAll(myClass, lineBreak))
            stringBuffer.append(lineBreak)
            stringBuffer.append(MethodUtil_S.viewAll(myClass, lineBreak))
            Return stringBuffer.toString()
        Else
            Return "Class Null"
        End If
        Return ""
    End Function
End Type

