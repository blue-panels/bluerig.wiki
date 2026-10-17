{* The report of a test run, a Smarty template over HTML *}
<!DOCTYPE html>
<html>
<head>
  <title>{$suite|escape} - {$cases|count} cases</title>
  <style>
    td.fail { color: {$colors.fail}; }
  </style>
</head>
<body class="{if $failed}red{else}green{/if}">
  <table>
  {foreach $cases as $case}
    <tr class="{cycle values='odd,even'}">
      <td>{$case.input}</td>
      <td {if !$case.ok}class="fail"{/if}>{$case.result}</td>
    </tr>
  {/foreach}
  </table>
  <script>
    const total = {$cases|count};
    if (total > 0) { console.log(`${total} cases`); }
  </script>
</body>
</html>
