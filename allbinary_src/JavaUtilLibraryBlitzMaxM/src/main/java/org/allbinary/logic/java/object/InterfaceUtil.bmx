' Generated Code Do Not Modify
' package org.allbinary.logic.java.anyType
' juses StringMaker CommonSeps

Type InterfaceUtil Extends JObject
    

    Method jinit_InterfaceUtil:InterfaceUtil()
        Return Self
    End Method
End Type

Type InterfaceUtil_S
    Global jinst:InterfaceUtil_S

    Function jc:InterfaceUtil_S()
        If jinst = Null Then
            jinst = New InterfaceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function viewAll:String(myClass:String, lineBreak:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local interfaces:String[] = myClass.getInterfaces()
        stringBuffer.append(lineBreak)
        stringBuffer.append("Interfaces: ")
        stringBuffer.append(lineBreak)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < interfaces.Length
            stringBuffer.append("Interface: ")
            stringBuffer.append(interfaces[index].getName())
            stringBuffer.append(lineBreak)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
    

    Function getClass:String(interfaceName:String, interfaces:String[])
        If ((interfaceName <> Null) And (interfaces <> Null)) And (interfaces.Length > 0) Then
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < interfaces.Length
                If JR.indexOf(interfaces[index].getName(), interfaceName) >= 0 Then
                    Return interfaces[index]
                End If
                    index :+ 1
                Wend
            End If
        End If
        Return Null
    End Function
    

    Function isImplemented:Int(clazz:String, anyType:Object)
        Local classes:String[] = JR.className(anyType).getInterfaces()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < classes.Length
            If (clazz).Compare(classes[index].getName()) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Function
    

    Function isImplemented:Int(className:String, anyType:Object)
        Local classes:String[] = JR.className(anyType).getInterfaces()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < classes.Length
            If JR.indexOf(classes[index].getName(), className) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Function
    

    Function isImplementedView:String(clazz:String, anyType:Object)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local classes:String[] = JR.className(anyType).getInterfaces()
        stringBuffer.append("isImplementedView: ~n")
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < classes.Length
            stringBuffer.append(clazz)
            stringBuffer.append(" should be = ")
            stringBuffer.append(classes[index].getName())
            stringBuffer.append(classes[index].getName())
            stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
                index :+ 1
            Wend
        End If
        Return stringBuffer.toString()
    End Function
End Type

