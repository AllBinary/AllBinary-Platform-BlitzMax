' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.visitor
' juses VisitorInterface CommonStrings BasicArrayList PreLogUtil AbFile JBoolean

Type BooleanFileVisitor Extends JObject Implements VisitorInterface
    Field commonStrings_t:CommonStrings
    Field filterStringBasicArrayList_BooleanFileVisitor:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BooleanFileVisitor()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_BooleanFileVisitor:BooleanFileVisitor(filterStringBasicArrayList:BasicArrayList)
        Self.jfields_BooleanFileVisitor()
        Self.setFilterStringBasicArrayList(filterStringBasicArrayList)
        PreLogUtil_S.put("Filter BasicArrayList: " + Self.getFilterStringBasicArrayList().toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return Self.visit(AbFile(anyType))
    End Method
    

    Method visit:JBoolean(file:AbFile)
        Local list:BasicArrayList = Self.getFilterStringBasicArrayList()
        Local size:Int = list.size()
        Local nextFileFilterString:String = ""
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            nextFileFilterString = String(list.get(index))
            If Self.visit(file, nextFileFilterString).booleanValue() Then
                Return JBoolean_S.jc().TRUE_
            End If
                index :+ 1
            Wend
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method getFilterStringBasicArrayList:BasicArrayList()
        Return Self.filterStringBasicArrayList_BooleanFileVisitor
    End Method
    

    Method setFilterStringBasicArrayList(filterStringBasicArrayList:BasicArrayList)
        Self.filterStringBasicArrayList_BooleanFileVisitor = filterStringBasicArrayList
    End Method
    

    Method visit:JBoolean(file:AbFile, fileNameString:String)
        Return JBoolean_S.jc().FALSE_
    End Method
End Type

Type BooleanFileVisitor_S
    Global jinst:BooleanFileVisitor_S

    Function jc:BooleanFileVisitor_S()
        If jinst = Null Then
            jinst = New BooleanFileVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

