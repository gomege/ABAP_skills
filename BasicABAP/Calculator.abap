*&---------------------------------------------------------------------*
*& Report ZCODE_CALCULATOR
*&---------------------------------------------------------------------*
*& Simple calculator built test-first (TDD) as a local class
*& with ABAP Unit tests. Operations: ADD (in progress).
*&---------------------------------------------------------------------*
REPORT zcode_calculator.

" -----------------------------------------------------------------------
" Selection screen: the user enters A and B
" -----------------------------------------------------------------------
PARAMETERS: p_a TYPE i DEFAULT 5,
            p_b TYPE i DEFAULT 3.

" -----------------------------------------------------------------------
" Production code: the calculator
" -----------------------------------------------------------------------
CLASS lcl_calculator DEFINITION FINAL.
  PUBLIC SECTION.
    METHODS add
      IMPORTING iv_a             TYPE i
                iv_b             TYPE i
      RETURNING VALUE(rv_result) TYPE i
      RAISING   cx_sy_arithmetic_overflow.
ENDCLASS.


CLASS lcl_calculator IMPLEMENTATION.
  METHOD add.
    rv_result = iv_a + iv_b.
  ENDMETHOD.
ENDCLASS.


" -----------------------------------------------------------------------
" Front door: runs when the user presses Execute (F8).
" Kept thin on purpose – all logic lives in lcl_calculator (unit-tested).
" -----------------------------------------------------------------------
START-OF-SELECTION.
  DATA(lo_calculator) = NEW lcl_calculator( ).
  DATA(lv_sum) = lo_calculator->add( iv_a = p_a
                                     iv_b = p_b ).

  WRITE / |{ p_a } + { p_b } = { lv_sum }|.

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
    METHODS add_overflow_raises_exception FOR TESTING.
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

  METHOD add_overflow_raises_exception.
    " 2147483647 is the largest value type i can hold
    TRY.
        mo_calculator->add( iv_a = 2147483647
                            iv_b = 1 ).
        cl_abap_unit_assert=>fail( msg = 'Overflow exception expected' ).
      CATCH cx_sy_arithmetic_overflow.
        " expected – reaching this point means the test passes
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
