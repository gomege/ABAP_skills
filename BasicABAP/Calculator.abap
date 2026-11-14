*&---------------------------------------------------------------------*
*& Report ZCODE_CALCULATOR
*&---------------------------------------------------------------------*
*& Simple calculator built test-first (TDD) as a local class
*& with ABAP Unit tests. Operations: ADD (in progress).
*&---------------------------------------------------------------------*
REPORT zcode_calculator.

" -----------------------------------------------------------------------
" Production code: the calculator
" -----------------------------------------------------------------------
CLASS lcl_calculator DEFINITION FINAL.
  PUBLIC SECTION.
    METHODS add
      IMPORTING iv_a             TYPE i
                iv_b             TYPE i
      RETURNING VALUE(rv_result) TYPE i.
ENDCLASS.


CLASS lcl_calculator IMPLEMENTATION.
  METHOD add.
    rv_result = iv_a + iv_b.
  ENDMETHOD.
ENDCLASS.


" -----------------------------------------------------------------------
" ABAP Unit tests
" -----------------------------------------------------------------------
CLASS ltc_calculator DEFINITION FINAL
  FOR TESTING RISK LEVEL HARMLESS DURATION SHORT.

  PRIVATE SECTION.
    DATA mo_calculator TYPE REF TO lcl_calculator.

    METHODS setup.
    METHODS add_two_positive_numbers FOR TESTING.
    METHODS add_negative_number      FOR TESTING.
ENDCLASS.


CLASS ltc_calculator IMPLEMENTATION.
  METHOD setup.
    " runs automatically before EACH test method -> every test gets a fresh calculator
    mo_calculator = NEW #( ).
  ENDMETHOD.

  METHOD add_two_positive_numbers.
    DATA(lv_result) = mo_calculator->add( iv_a = 2
                                          iv_b = 3 ).

    cl_abap_unit_assert=>assert_equals( exp = 5
                                        act = lv_result ).
  ENDMETHOD.

  METHOD add_negative_number.
    DATA(lv_result) = mo_calculator->add( iv_a = -4
                                          iv_b = 1 ).

    cl_abap_unit_assert=>assert_equals( exp = -3
                                        act = lv_result ).
  ENDMETHOD.
ENDCLASS.
