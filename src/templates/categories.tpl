{*
This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; if not, write to the Free Software
Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
*}

<!DOCTYPE html>
<html lang="{$opt.language}">
<head>
	<title>{$messages.tpl.categories.title}</title>
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet">
	<script src="//ajax.googleapis.com/ajax/libs/jquery/1.7.2/jquery.min.js"></script>
	<script src="bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="js/jquery.validate.min.js"></script>
	<script src="js/giftreg.js"></script>

	<script language="JavaScript" type="text/javascript">
		$(document).ready(function() {
			$("#categoryform").validate({
				highlight: validate_highlight,
				success: validate_success,
				rules: {
					category: {
						required: true,
						maxlength: 50
					}
				},
				messages: {
					category: {
						required: "{$messages.tpl.categories.required|escape:'javascript'}",
						maxlength: "{$messages.tpl.categories.maxlength|escape:'javascript'}"
					}
				}
			});
		});
	</script>
</head>
<body>
	{include file='navbar.tpl' isadmin=$isadmin}

	<div class="container" style="padding-top: 60px;">

		{if isset($message)}
			<div class="row">
				<div class="col-12">
					<div class="alert alert-info">{$message|escape:'htmlall'}</div>
				</div>
			</div>
		{/if}

		{if $opt.show_helptext}
			<div class="row">
				<div class="col-12">
					<div class="alert alert-info">
						{$messages.tpl.categories.help}
						{$messages.tpl.categories.warning}
					</div>
				</div>
			</div>
		{/if}

		<div class="row">
			<div class="col-12">
				<div class="card p-3">
					<h3>{$messages.tpl.categories.heading}</h3>
					<div class="table-responsive">
					<table class="table table-bordered table-striped">
						<thead>
							<tr>
								<th>{$messages.tpl.categories.category}</th>
								<th>{$messages.tpl.categories.item_count}</th>
								<th>&nbsp;</th>
							</tr>
						</thead>
						<tbody>
							{foreach from=$categories item=row}
								<tr>
									<td>{$row.category|escape:'htmlall'}</td>
									<td>{$row.itemsin}</td>
									<td>
										<a href="categories.php?action=edit&categoryid={$row.categoryid}#catform"><img src="images/pencil.png" border="0" title="{$messages.tpl.categories.edit|escape:'htmlall'}" alt="{$messages.tpl.categories.edit|escape:'htmlall'}" /></a>
										<a href="categories.php?action=delete&categoryid={$row.categoryid}"><img src="images/bin.png" border="0" title="{$messages.tpl.categories.delete|escape:'htmlall'}" alt="{$messages.tpl.categories.delete|escape:'htmlall'}" /></a>
									</td>
								</tr>
							{/foreach}
						</tbody>
					</table>
					</div>
					<h5><a href="categories.php#catform">{$messages.tpl.categories.add_link}</a></h5>
				</div>
			</div>
		</div>

		<a name="catform">
		<div class="row">
			<div class="col-12">
				<form name="categoryform" id="categoryform" method="get" action="categories.php" class="card p-3">
					{if isset($action)}
						{if $action == "edit" || (isset($haserror) && $action == "update")}
							<input type="hidden" name="categoryid" value="{$categoryid}">
							<input type="hidden" name="action" value="update">
						{elseif $action == "" || (isset($haserror) && $action == "insert")}
							<input type="hidden" name="action" value="insert">
						{/if}
					{/if}
					<fieldset>
						<legend>{if $action == "edit"}{$messages.tpl.categories.edit_legend|replace:'%s':$category|escape:'htmlall'}{else}{$messages.tpl.categories.add_legend}{/if}</legend>
						<div class="row mb-3 {if isset($category_error)}text-danger{/if}">
							<label class="col-sm-3 col-form-label" for="category">{$messages.tpl.categories.field}</label>
							<div class="col-sm-9">
								<input id="category" name="category" type="text" class="form-control" value="{$category|escape:'htmlall'}" maxlength="255">
								{if isset($category_error)}
									<span class="invalid-feedback d-block">{$category_error|escape:'htmlall'}</span>
								{/if}
							</div>
						</div>
						<div class="d-flex gap-2">
							<button type="submit" class="btn btn-primary">{if $action == "" || $action == "insert"}{$messages.tpl.common.add}{else}{$messages.tpl.common.update}{/if}</button>
							<button type="button" class="btn btn-secondary" onClick="document.location.href='categories.php';">{$messages.tpl.common.cancel}</button>
						</div>
					</fieldset>
				</form>
			</div>
		</div>
	</div>
</body>
</html>
